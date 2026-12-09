(display (car ''abracadabra))

; The reason for quote being what is displayed is because she technically 
; passed (quote (quote abracadabra)) so taking the car of that is just quote

; That outer quote keeps its argument from being evaluated, so the passed argument evaluates to a two
; element list of (quote abracadabra)