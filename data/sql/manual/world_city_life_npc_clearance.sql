-- City Life: give spots room around NPCs. Apply manually to WORLD after the location files.
-- CityLife.Behaviour.NpcClearance / FlightMasterClearance keep resident destinations away from
-- NPCs, mailboxes and flight masters. Most bundled spots are anchored exactly on such a spawn, so a
-- few default radii leave no room outside that clearance:
--  * the Dalaran and Orgrimmar fishing anchors (radius 1) only offered the trainer's own position;
--  * flight master spots (radius 2, 5 or 6) leave little or no room outside the 4 yd clearance.
-- Only the bundled default radii are changed; administrator-customized radii remain untouched.
-- Rerunnable: the radius guards no longer match after the first application.
-- Afterwards use .citylife reload, or restart worldserver.
UPDATE `city_life_spot` SET `radius`=4
WHERE `hub_id` IN (SELECT `id` FROM `city_life_hub`
    WHERE (`name`='CustomFishingDalaran' AND `map_id`=571) OR (`name`='CustomFishingOrgrimmar' AND `map_id`=1))
  AND `name`='CustomAnchor'
  AND `category`='fishing'
  AND ABS(`radius`-1)<0.01;

UPDATE `city_life_spot` AS `spot`
INNER JOIN `city_life_hub` AS `hub` ON `hub`.`id`=`spot`.`hub_id` SET `spot`.`radius`=7
WHERE `spot`.`category`='flight'
  AND (
    (`hub`.`name` IN ('Stormwind','Orgrimmar','Ironforge','Undercity','ThunderBluff','Exodar','Silvermoon',
                      'Shattrath','Dalaran','Gadgetzan','HonorHold','Thrallmar','Darkshire')
      AND `spot`.`name`='FlightMaster')
    OR (`hub`.`name`='SentinelHill' AND `spot`.`name`='Thor')
    OR (`hub`.`name`='MenethilHarbor' AND `spot`.`name`='ShelleiBrondir')
    OR (`hub`.`name`='Auberdine' AND `spot`.`name`='CaylaisMoonfeather')
    OR (`hub`.`name`='Crossroads' AND `spot`.`name`='Devrak')
    OR (`hub`.`name`='Stonard' AND `spot`.`name`='Breyk')
    OR (`hub`.`name`='CampTaurajo' AND `spot`.`name`='OmusaThunderhorn')
    OR (`hub`.`name`='Ratchet' AND `spot`.`name`='Bragok')
    OR (`hub`.`name`='LightsHopeChapel' AND `spot`.`name`='KhaelynSteelwing')
  )
  AND (ABS(`spot`.`radius`-2)<0.01 OR ABS(`spot`.`radius`-5)<0.01 OR ABS(`spot`.`radius`-6)<0.01);
