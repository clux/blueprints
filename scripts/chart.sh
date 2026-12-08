#!/bin/bash
set -euxo pipefail

PREFIX="${1}"
TRIM="*"
MAX_TICKS=646000

belt-charts bar "${PREFIX}_verbose_metrics.csv" \
  --remove-first-ticks 120 \
  --max-ticks ${MAX_TICKS} \
  --max-update 2500 \
  --allow-unfiltered-metrics \
  --metrics "wholeUpdate,entityUpdate,controlBehaviorUpdate,transportLinesUpdate,electricHeatFluidCircuitUpdate,turretTargetAcquisition,spacePlatforms" \
  -a average \
  -o "bar.png" \
  --trim-prefix "${TRIM}" \

belt-charts summary "${PREFIX}_verbose_metrics.csv" \
  -o "overview.png" \
  --aggregate-strategy average \
  --title-override "prom" \
  --summary-table true \
  --summary-table-file true \
  --allow-unfiltered-metrics \
  --metrics "wholeUpdate,entityUpdate,controlBehaviorUpdate,transportLinesUpdate,electricHeatFluidCircuitUpdate,turretTargetAcquisition,spacePlatforms,collectorNavMeshPathfinding" \
  --remove-first-ticks 120 \
  --max-ticks ${MAX_TICKS} \
  --stddev-filter 1 \
  --trim-prefix "$TRIM"

# identify errouneous runs
belt-charts ups-per-run "${PREFIX}_verbose_metrics.csv" \
  --remove-first-ticks 120 \
  --max-ticks ${MAX_TICKS} \
  -o "ups.png" \
  --trim-prefix "${TRIM}" \

# NB: metrics columns;
# tick,run,wholeUpdate,latencyUpdate,gameUpdate,planetsUpdate,controlBehaviorUpdate,transportLinesUpdate,electricHeatFluidCircuitUpdate,electricNetworkUpdate,heatNetworkUpdate,fluidFlowUpdate,entityUpdate,turretTargetAcquisition,lightningUpdate,tileHeatingUpdate,pollutionUpdate,particleUpdate,mapGenerator,mapGeneratorBasicTilesSupportCompute,mapGeneratorBasicTilesSupportApply,mapGeneratorCorrectedTilesPrepare,mapGeneratorCorrectedTilesCompute,mapGeneratorCorrectedTilesApply,mapGeneratorVariations,mapGeneratorEntitiesPrepare,mapGeneratorEntitiesCompute,mapGeneratorEntitiesApply,spacePlatforms,collectorNavMesh,collectorNavMeshPathfinding,collectorNavMeshRaycast,crcComputation,consistencyScraper,logisticManagerUpdate,constructionManagerUpdate,pathFinder,trains,trainPathFinder,commander,chartRefresh,luaGarbageIncremental,chartUpdate,scriptUpdate,LogisticRobot,ConstructionRobot,Inserter,Roboport,Loader,AssemblingMachine,AgriculturalTower,OldAgriculturalTower,Furnace,MiningDrill,FluidWagon,ArtilleryWagon,InfinityCargoWagon,CargoWagon,Locomotive,Character,Boiler,Generator,BurnerGenerator,Reactor,Lab,LandMine,ArtilleryFlare,ArtilleryProjectile,ArtilleryTurret,Beam,Car,SpiderVehicle,TemporaryContainer,CharacterCorpse,CombatRobot,CaptureRobot,Corpse,ElectricEnergyInterface,EnemySpawner,Explosion,FlameThrowerExplosion,FluidStream,FluidTurret,FlyingTextEntity,FusionGenerator,FusionReactor,Gate,HeatInterface,HighlightBoxEntity,InfinityContainer,InfinityPipe,ItemRequestProxy,OffshorePump,ParticleSource,PowerSwitch,Projectile,Pump,Valve,Radar,ProgrammableSpeaker,RocketSilo,RocketSiloRocket,CargoPod,SmokeWithTrigger,SpeechBubble,Sticker,Turret,AsteroidCollector,Asteroid,Thruster,SpiderUnit,Unit,

# NB: options; https://github.com/abucnasty/belt-charts/blob/main/README.md

# ./belt-charts/dist/index.js entity-summary "${PREFIX}.csv" -o "entity-summary.png" --remove-first-ticks 1500 \
#   -a average \
#   --top-n 15 \
#   --min-percent 1 \
#   --trim-prefix "clux-v" \
#   --summary-table true \
#   --summary-table-file true

belt-charts boxplot "${PREFIX}_verbose_metrics.csv" \
  --remove-first-ticks 120 \
  --max-ticks ${MAX_TICKS} \
  --trim-substring "_verbose_metrics" \
  --trim-prefix "$TRIM" -o boxplot.png

belt-charts entity-matrix "${PREFIX}_verbose_metrics.csv" \
  --remove-first-ticks 120 \
  --max-ticks ${MAX_TICKS} \
  --top-n 18 \
  --trim-substring "_verbose_metrics" \
  --trim-prefix "$TRIM" -o entity_matrix.png
