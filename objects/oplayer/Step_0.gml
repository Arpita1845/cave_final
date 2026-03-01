// ------------------
// INPUT
// ------------------
xsp = 0;

if (keyboard_check(vk_left))  xsp = -move_speed;
if (keyboard_check(vk_right)) xsp =  move_speed;


// ------------------
// GRAVITY
// ------------------
ysp += grav;


// ------------------
// HORIZONTAL MOVE
// ------------------
if (!place_meeting(x + xsp, y, osolid))
{
    x += xsp;
}


// ------------------
// VERTICAL MOVE
// ------------------
if (!place_meeting(x, y + ysp, osolid))
{
    y += ysp;
}
else
{
    if (ysp > 0) // falling
    {
        while (!place_meeting(x, y + 1, osolid))
        {
            y += 1;
        }
    }
    ysp = 0;
}


// ------------------
// JUMP
// ------------------
if (place_meeting(x, y + 1, osolid))
{
    if (keyboard_check_pressed(vk_up))
    {
        ysp = jump_power;
    }
}


// ------------------
// COINS
// ------------------
var c = instance_place(x, y, ocoin);
if (c != noone)
{
    instance_destroy(c);
    score += 1;
}


// ------------------
// DOOR
// ------------------
if (place_meeting(x, y, odoor))
{
    room_goto(Room2);
}


// ------------------
// SPIKES
// ------------------
if (place_meeting(x, y, oSpikes))
{
    room_restart();
}


// ------------------
// FALL RESET
// ------------------
if (y > room_height + 100)
{
    room_restart();
}
if place_meeting(x, y,odoor2)
{
    room_goto(Room2);
}

if (place_meeting(x, y, odoor)) {
    if (room == Room2) {
        room_goto(Room1); // after Level 2, go back to Level 1
    } else {
        room_goto_next(); // otherwise go to the next room
    }
}