# kompilera om koden:
vcom -2002 ${design}.vhdl
vcom -2002 ${design}_tb.vhdl

# starta om simuleringen (men håll den öppen):
restart -f

# Kör så länge det finns aktiviteter att göra (d.v.s. så länge klockan går):
run -a

# Zooma wave-fönster till att visa allt:
# wave zoom full

echo "Testad fil: " [file join [pwd] "${design}.vhdl"]

