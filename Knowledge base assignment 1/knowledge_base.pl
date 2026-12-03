matatu(matatu1).
matatu(matatu2).
matatu(matatu3).
matatu(matatu4).
bus(bus1).
bus(bus2).
bus(bus3).
route(route1).
route(route2).
route(route3).
route(route4).
route(route5).
route(route6).
route(route7).
stage(kencom).
stage(railways).
stage(odeon).
stage(ngara).
stage(ruiru).
stage(athi_river).
stage(kayole).
stage(muthurwa).
stage(savannah).
stage(roysambu).
stage(kinoo).
stage(westlands).
stage(rongai).
city(nairobi).
locatedIn(kencom, nairobi).
locatedIn(railways, nairobi).
locatedIn(odeon, nairobi).
locatedIn(ngara, nairobi).
ownedBy(matatu1, "City hoppa").
ownedBy(matatu2, "Raj travelers").
ownedBy(matatu3, "City Shuttle").
ownedBy(matatu4, "Embasava").
ownedBy(bus1, "Super metro").
ownedBy(bus2, "Nicco movers").
ownedBy(bus3, "Raj Travelers").
starts(route1, kencom).
ends(route1, ruiru).
charges(route1, 100).
normalTime(route1, 40 ).
congestedTime(route1, 80 ).
starts(route2, railways).
ends(route2, athi_river).
charges(route2, 100).
normalTime(route2, 40 ).
congestedTime(route2, 100 ).
starts(route3, odeon).
ends(route3, kayole).
charges(route3, 70).
normalTime(route3, 30 ).
congestedTime(route3, 50 ).
starts(route4, muthurwa).
ends(route4, savannah).
charges(route4, 50).
normalTime(route4, 20 ).
congestedTime(route4, 60 ).
starts(route5, ngara).
ends(route5, roysambu).
charges(route5, 50).
normalTime(route5, 30 ).
congestedTime(route5, 50 ).
starts(route6, westlands).
ends(route6, kinoo).
charges(route6, 70).
normalTime(route6, 60 ).
congestedTime(route6, 90 ).
starts(route7, rongai).
ends(route7, railways).
charges(route7, 80).
normalTime(route7, 30 ).
congestedTime(route7, 60 ).
serves(matatu1, route1).
serves(matatu2, route2).
serves(matatu3, route3).
serves(matatu4, route4).
serves(bus1, route5).
serves(bus2, route6).
serves(bus3, route7).
currentlyIn(matatu1, kencom).
currentlyIn(matatu2, railways).
currentlyIn(matatu3, odeon).
currentlyIn(matatu4, muthurwa).
currentlyIn(bus1, ngara).
currentlyIn(bus2, westlands).
currentlyIn(bus3, rongai).
sameCityStage(X, Y) :-
    X = Y.

sameCityStage(X, Y) :-
    locatedIn(X, City),
    locatedIn(Y, City).

vehicleTrip(V, X, Y) :-
    serves(V, R),
    starts(R, BoardingStage),
    ends(R, Y),
    sameCityStage(X, BoardingStage).

vehicleTrip(V, X, Y) :-
    serves(V, R),
    ends(R, BoardingStage),
    starts(R, Y),
    sameCityStage(X, BoardingStage).

trip([], X, X).

trip([V], X, Y) :-
    vehicleTrip(V, X, Y).

trip([V | Rest], X, Y) :-
    vehicleTrip(V, X, Z),
    trip(Rest, Z, Y).
