import QtQuick
import Quickshell.Io

// The player's save: ~/.config/paradise/save.json, next to settings.json and apart from it
// (services/Story loads it). Settings are how the desktop is set up; the save is what the
// player did and where the story is. It survives shell restarts and project updates —
// the installer and updates never touch it; `paradise game reset` (or Settings → System,
// developer mode) starts it over.
JsonAdapter {
    property int version: 1
    property double createdAt: 0

    // who rules the corner and what came with her (was settings.json → y2k.*)
    property JsonObject player: JsonObject {
        property string character: "guardian"  // guardian | demoness
        property double demonSince: 0       // ms; she fell
        property double lastPlea: 0         // ms; the last try to get out of underworld (one per 10 minutes)
        property double wheelAt: 0          // the Wheel of Underworld's last spin (one per 20 minutes)
        property double cursedUntil: 0      // the wheel's cursed cursor: another underworld cursor until then
        property string cursedWas: ""       // the underworld cursor it replaced
        property var pranks: []             // the demoness's pranks this fall [{id, key, old, new, at, undone}]
        property double nextPrank: 0        // ms; not before
        property int returns: 0             // times the guardian came back from underworld; 3 open the portal
        property var angelSaved: null       // the theme mode kept while the demoness rules ({mode}; older saves: heaven's wallpaper too)
        property var hellWall: null         // underworld's wallpaper {circle, picked, fallback, outputs, workspaces}: the circle's painting or the player's pick in it (C2)
        // how cold the guardian is towards the player (story/game.json → guardian): the throws' frost,
        // the last throw and the last thaw (ms), the cold route (for good) and when it began
        property int frost: 0
        property double lastThrow: 0
        property double thawAt: 0
        property bool coldRoute: false
        property double coldSince: 0
        property bool coldSeen: false       // the cold route's scene has played
        // her step past cold (story/game.json → guardian.cast_down): the betrayals counted, a trip down
        // that will change her (marked as it begins), changed (for good) and since when
        property int betrayals: 0
        property bool fallenDue: false
        property bool cast_down: false
        property double fallenSince: 0
        property bool fallenSeen: false     // her first words after it have been said
        // her diary read behind her back (services/Diary → watch, story/diary.json → watch):
        // trust left (-1 = not set yet: the rules' start), times caught, the diary hidden in
        // Settings since the first time, the trust marks already crossed (each chills her once)
        property int trust: -1
        property int diaryCaught: 0
        property bool diaryHidden: false
        property var trustMarks: []
    }

    // the story's variables: the sins the player's choices weigh (limbo lust gluttony greed
    // wrath heresy violence fraud treachery — one per circle) and whatever flags the scenes set
    property var vars: ({})

    // underworld
    property JsonObject underworld: JsonObject {
        property string circle: ""          // the circle the player is in ("" = not in underworld)
        property var path: []               // the circles of this fall, in the order seen
        property var fallCircles: []        // circles a fall began in: each once, then all over again
        property int falls: 0
        property int attempts: 0            // tries to get out from this circle
        property int silences: 0            // trials answered with silence, this fall
        property bool limbo: false          // the limbo outcome: neither here nor there
        property double limboSince: 0
        property bool pact: false           // signed: something of hers stays in heaven
        property bool amnesty: false        // fell under the old rules (before the circles): let out at the next start
        property var outcomes: []           // [{kind: stars|pact|limbo|amnesty, circle, at}]
        property var close: ({})            // each circle's demoness and the player: {circle: {points, talkAt, giftAt, stayAt}}
    }

    // the achievements (services/Achievements, story/achievements.json): only while the game is on.
    // got: {id: ms} earned; items: heaven's things they gave ({item: ms}, kept even if the
    // list changes later); counts: {event: n, "event:key": n}; kinds: {event: [keys]} (the
    // different keys seen: Start's looks, the circles); since: ms the counting began; diary: the
    // Guardian's diary pages read and announced
    property JsonObject achievements: JsonObject {
        property var got: ({})
        property var items: ({})
        property var counts: ({})
        property var kinds: ({})
        property double since: 0
        property var diary: ({})            // the Guardian's diary (services/Diary): {read: {page: ms}, seen: {page: ms}}
    }

    // petting the helper (services/Guardian → petting): how tender each of them has grown.
    // {love, day: "yyyy-MM-dd" of the last petting, today: how much it warmed her that day, at: ms}
    property JsonObject pet: JsonObject {
        property var guardian: ({})
        property var demoness: ({})
    }

    // the flip phone's line (services/PhoneLine): messages [{from | to, text, at, read}], the
    // call log [{who, name, kind: in | out | missed, at}], the best Snake score, and when she
    // called (for how often she may): {day, count, last, first, late, morning, miss, text}
    property JsonObject phone: JsonObject {
        property var sms: []
        property var log: []
        property int snake: 0
        property var calls: ({})
        // stage 3: counts for the tuning's locks {calls, sms, riddles, demoness, raid}, the tunes she
        // sent [id], the tuning pieces a code of the day gave ["cat:item"], today's code {day, idx,
        // solved}, when the phone was dropped (ms, 0 = whole), the selfies [{path, at, who}]
        property var stats: ({})
        property var tunes: []
        property var gifts: []
        property var daily: ({})
        property double cracked: 0
        property var album: []
        // the battery {lvl, at, plug, plugAt, hungry, off, warned, full, smoked}; her hints
        // {seen, lost (heard under the hiss), told (a sister told them whole)}; what each one
        // remembers of you {who: {said, tags, at}}; the voicemail [{who, sister, at, lines, lore,
        // heard}]; messages waiting for the phone to come on
        property var batt: null
        property var lore: ({})
        property var mem: ({})
        property var voice: []
        property var pending: []
    }

    // the bar's «Забег» (services/Waiting): the best score per command {"cargo build": n} and
    // how many waits the cat ran to the end
    property JsonObject runner: JsonObject {
        property var best: ({})
        property int runs: 0
    }

    // every choice the player made: [{scene, node, choice, tone, at}] (the last 400)
    property var choices: []
    // the novel's progress (was ~/.local/state/paradise/novel.json) and the running scene
    property var novel: null
}
