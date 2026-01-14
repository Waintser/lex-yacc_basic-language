P_start [
    num tamSayi = 10;
    deci ondalikli = 3.14;
    lett harf = 'A';

    loop (num i = 0; i++) {
        tamSayi = tamSayi + 1;
        
        if_ (tamSayi =_ 20) [
            return_l;  
        ] 
        else_ [
            harf = 'C';
        ]
    }

    if_ (ondalikli !=_ 5.5) [
        tamSayi = 0;
    ]
] P_end