var imagen1 = new Image();
imagen1.src = "chiquilin.jpg"

var imagen2 = new Image();
imagen2.src = "2277570.jpg"

let i = 1;

function changeImage(){
    if(i==1){
        document.querySelector('img').src = imagen2.src;
        i=2;
    } else {
        document.querySelector('img').src = imagen1.src;
        i=1;
    }
}