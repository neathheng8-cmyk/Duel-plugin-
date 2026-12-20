# PracticeCore (Paper 1.21.x)

## Build (needs JDK 21 + Maven)
    mvn clean package
Jar = target/PracticeCore.jar -> put in your server's plugins/ folder.

## Setup in game (OP)
1. /setlobby
2. /arena create arena1 ; stand at spawn 1 -> /arena set arena1 1 ; stand at spawn 2 -> /arena set arena1 2
3. Players: right-click Iron Sword (unranked) / Diamond Sword (ranked) / Book (kit editor)

## Commands
/duel <player> <kit>, /duel accept <player>, /queue [ranked], /leave, /kiteditor, /stats [player], /leaderboard <kit>, /lobby
Admin: /arena create|set|delete|list, /setlobby

## Kits: NoDebuff, Gapple, Classic (can build), Combo (no hit delay), Sumo (knock off platform)
Edit/add kits in Kits.java.
