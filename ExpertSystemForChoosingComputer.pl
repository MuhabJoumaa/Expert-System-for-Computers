criteria_of_the_needs([budget, processing_power, storage_capacity, graphics_performance, intended_use, ram, display_resolution]).

values(budget, [low, medium, high]).
values(processing_power, [low, medium, high]).
values(storage_capacity, [low, medium, high]).
values(graphics_performance, [low, medium, high]).
values(intended_use, [gaming, work]).
values(ram, [8, 16, 32, 64]).
values(display_resolution, [fhd, uhd]).

processor(i3).
processor(i5).
processor(i7).
processor(i9).

storage(ssd).
storage(hdd).

graphics_card(gtx_1050).
graphics_card(gtx_1060).
graphics_card(rtx_2060).
graphics_card(rtx_3070).
graphics_card(rtx_3080).

memory(8).
memory(16).
memory(32).
memory(64).

display_res(fhd).
display_res(uhd).

suboptimal_configuration(Configuration) :-
    criteria_of_the_needs(Criteria),
    findall(Criterion-Value, (member(Criterion, Criteria), ask_user(Criterion, Value)), Answers),
    configuration(Configuration, Answers).

ask_user(Criterion, Value) :-
    format('What is your preferred value for ~w?~n', [Criterion]),
    read(Value).

configuration(Configuration, Answers) :-
    findall(Component, (member(Criterion-Value, Answers), component(Criterion, Value, Component)), Components),
    list_to_set(Components, UniqueComponents),
    Configuration =.. [computer|UniqueComponents].

component(budget, low, processor(i3)).
component(budget, medium, processor(i5)).
component(budget, high, processor(i7)).
component(budget, high, processor(i9)).
component(processing_power, low, processor(i3)).
component(processing_power, medium, processor(i5)).
component(processing_power, high, processor(i7)).
component(processing_power, high, processor(i9)).
component(storage_capacity, low, storage(hdd)).
component(storage_capacity, medium, storage(ssd)).
component(storage_capacity, high, storage(ssd)).
component(graphics_performance, low, graphics_card(gtx_1050)).
component(graphics_performance, medium, graphics_card(gtx_1060)).
component(graphics_performance, high, graphics_card(rtx_2060)).
component(graphics_performance, high, graphics_card(rtx_3070)).
component(graphics_performance, high, graphics_card(rtx_3080)).
component(intended_use, gaming, graphics_card(rtx_2060)).
component(intended_use, gaming, graphics_card(rtx_3070)).
component(intended_use, gaming, graphics_card(rtx_3080)).
component(intended_use, work, processor(i5)).
component(ram, 8, memory(8)).
component(ram, 16, memory(16)).
component(ram, 32, memory(32)).
component(ram, 64, memory(64)).
component(display_resolution, fhd, display_res(fhd)).
component(display_resolution, uhd, display_res(uhd)).
