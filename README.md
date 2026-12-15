![The centauri logo](https://github.com/ecl1pzee/centauri/blob/main/centaurilogo)

successor of kinit that (will) actually work(s)!

this is a solo project of mine, so aureliusxyz will not be helping me, he is focusing on set else :eyes: :eyes:

# design
centauri has CLI design of the s6 init system

here is how the cli works:

```
./c1-start # start service(s)
./c1-stop  # stop service(s)
./c1-view  # view status of service
```
now you may be asking, where's enable and disable to make stuff run on boot?

wellllll thats different here

to make stuff start on boot, there is a file in /etc/centauri called autostart.txt

its very simple, you just put the name of a service to autostart on boot there, and centauri will do what it must

to start services, there is a c1-init binary thats supervising and waiting for requests from the ./c1-* and will do whatever the request wants

simple rite

if you're wondering why its called c1 the number is a major release, and to keep the name simple and rememberable 

to keep stability you can use ./c0-* which is always going to work








# why is this design even a thing

its simple nothing complex and modular (and very scriptable!)

# eta wen
probably in a month I got burn out :(
