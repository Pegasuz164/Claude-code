"""Génère pokemon.json à partir des CSV de PokeAPI (github.com/PokeAPI/pokeapi, data/v2/csv).
Usage : python3 build_data.py <dossier_csv> <sortie.json> [dernier_numéro=151]"""
import csv, json, sys, re
D=sys.argv[1]; FR='5'; LAST=int(sys.argv[3]) if len(sys.argv)>3 else 151
def rows(n): return list(csv.DictReader(open(f"{D}/{n}.csv",encoding='utf-8')))
species={r['id']:r for r in rows('pokemon_species') if int(r['id'])<=LAST}
pokemon={r['id']:r for r in rows('pokemon') if int(r['id'])<=LAST}
names={};nameEn={};genus={}
for r in rows('pokemon_species_names'):
    if r['pokemon_species_id'] in species:
        if r['local_language_id']==FR: names[r['pokemon_species_id']]=r['name']; genus[r['pokemon_species_id']]=r['genus']
        if r['local_language_id']=='9': nameEn[r['pokemon_species_id']]=r['name']
flav={}
for r in rows('pokemon_species_flavor_text'):
    s=r['species_id']
    if s in species and r['language_id']==FR:
        v=int(r['version_id'])
        if s not in flav or v>flav[s][0]: flav[s]=(v,r['flavor_text'])
types={}
for r in rows('pokemon_types'):
    if r['pokemon_id'] in pokemon: types.setdefault(r['pokemon_id'],[]).append((int(r['slot']),int(r['type_id'])))
TYPE_IDS={1:'normal',2:'fighting',3:'flying',4:'poison',5:'ground',6:'rock',7:'bug',8:'ghost',9:'steel',10:'fire',11:'water',12:'grass',13:'electric',14:'psychic',15:'ice',16:'dragon',17:'dark',18:'fairy'}
STAT={1:'hp',2:'attack',3:'defense',4:'specialAttack',5:'specialDefense',6:'speed'}
stats={}
for r in rows('pokemon_stats'):
    if r['pokemon_id'] in pokemon and int(r['stat_id']) in STAT: stats.setdefault(r['pokemon_id'],{})[STAT[int(r['stat_id'])]]=int(r['base_stat'])
abn={r['ability_id']:r['name'] for r in rows('ability_names') if r['local_language_id']==FR}
abil={}
for r in rows('pokemon_abilities'):
    if r['pokemon_id'] in pokemon: abil.setdefault(r['pokemon_id'],[]).append((int(r['slot']),abn[r['ability_id']],r['is_hidden']=='1'))
out=[]
for i in range(1,LAST+1):
    s=str(i); sp=species[s]; p=pokemon[s]
    cat=genus[s] if genus[s].startswith('Pokémon') else f"Pokémon {genus[s]}"
    txt=re.sub(r'[\s\u00ad\f]+',' ',flav[s][1]).strip()
    out.append(dict(id=i,name=names[s],englishName=nameEn[s],category=cat,
      types=[TYPE_IDS[t] for _,t in sorted(types[s])],
      height=int(p['height'])/10, weight=int(p['weight'])/10,
      stats=stats[s],
      abilities=[dict(name=n,isHidden=h) for _,n,h in sorted(abil[s])],
      description=txt,
      evolvesFrom=int(sp['evolves_from_species_id']) if sp['evolves_from_species_id'] else None,
      evolutionChain=int(sp['evolution_chain_id']),
      captureRate=int(sp['capture_rate']),
      isLegendary=sp['is_legendary']=='1', isMythical=sp['is_mythical']=='1'))
json.dump(out,open(sys.argv[2],'w',encoding='utf-8'),ensure_ascii=False,indent=1)
print(f"{len(out)} Pokémon écrits dans {sys.argv[2]}")
