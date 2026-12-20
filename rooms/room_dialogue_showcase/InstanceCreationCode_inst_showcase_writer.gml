next_room = room_title;
actor = instance_create_layer(0, 0, layer, obj_dialogueactor);
pages = [
    "some king of dialogue tester",
    {
        text: "peeeeenis",
        pose: "phoenix_neutral",
        speaker: spr_ui_nameplate_phoenix
    },
    {
        text: "My name is Maya! I like Ralsei Deltarune!",
        pose: "maya_neutral",
        speaker: spr_ui_nameplate_maya
    },
    {
        text: "Blahhhhhhhhhhhhhhhhhhhhhhhhh blahhhhhhhhhhhhhhhhhhhhhhhhh oooooooooooooooooooooooooooooooooooooo manual page making or whatever you want to call it AHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHHH",
        pose: "phoenix_thinking",
        speaker: spr_ui_nameplate_phoenix
    },
    {
        text: "First line.\nSecond line.\nThird line.\nFourth line, next page.\nFifth line.\nSixth line.",
        pose: "maya_thinking",
        speaker: spr_ui_nameplate_maya
    },
    {
        text: "Am i gay for Wright?",
        pose: "edgeworth_reading",
        speaker: spr_ui_nameplate_edgeworth,
        speed: 20
    },
    {
        text: "YOU'RE BLUE NOW. THATS MY ATTACK!! NYEH HEH HEH!!",
        pose: "phoenix_neutral",
        talk: false,
        speaker: spr_ui_nameplate_phoenix,
        colour: make_colour_rgb(112, 176, 255),
        sound: noone
    },
    {
        text: "Orange fucking SUCKS",
        pose: "maya_neutral",
        speaker: spr_ui_nameplate_maya,
        colour: make_colour_rgb(255, 168, 64)
    },
    {
        text: "Slow reveal. Try skipping me idiot",
        pose: "edgeworth_neutral",
        speaker: spr_ui_nameplate_edgeworth,
        speed: 12
    },
    {
        text: "Fast reveal, back to white.",
        pose: "maya_neutral",
        speaker: spr_ui_nameplate_maya,
        speed: 60
    },
    {
        text: "nobody 56789 !?.,':()-/+%&\"",
        pose: "",
        speed: 0,
        sound: noone
    },
    {
        text: "auto",
        colour: make_colour_rgb(112, 224, 144),
        auto_delay: 2
    },
    {
        text: [
            "Talking...", {wait: 90},
            "\nIdle during that wait.",
            {pause: true},
            "\nTalking again."
        ],
        pose: "phoenix_neutral",
        speaker: spr_ui_nameplate_phoenix
    },
    {
        text: [
            "A pose change...", {wait: 30},
            {pose: "phoenix_thinking"},
            "\nNow the thinking pose.",
            {pause: true},
            {pose: "phoenix_neutral"},
            "\nBack to neutral."
        ],
        pose: "phoenix_neutral",
        speaker: spr_ui_nameplate_phoenix
    },
    {
        text: [
            {talk: false}, "(Thinking without lip movement.)",
            {pause: true},
            {talk: true}, "\nSpeaking normally again."
        ],
        pose: "maya_thinking",
        speaker: spr_ui_nameplate_maya
    },
    {
        text: "FUCK YOU",
        pose: "phoenix_neutral",
        speaker: spr_ui_nameplate_phoenix
    }
];
