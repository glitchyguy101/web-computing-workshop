//Functions =>

// let name = "Shravan";
// function greet(){
//     console.log(`Hello ${name}`);
// };
// greet();

function greet (){
    let firstName = "Jidnesh";
    console.log(firstName);
}

function add (){
    let num1 = 2;
    let num2 = 3;
    return num1 + num2;
}
// console.log(add());

let sum = (a, b) => a+b;
// console.log(sum(2, 4));

let product = (a, b) => a*b;
// console.log(product(2,4));

// console.log(num1);



// Scope of varriable in Conditional blocks
let name = "Shravna";
if(name == "Shravna") {
    let lastName = "Ambavale";
    console.log(lastName);
}