//Loops

// for(let i=10; i>0;i-=2){
//     console.log(i);
// }

let sum = 0;

// for(let i=0;i<10;i++){
//     sum+=i;
// }
// console.log(sum)


// for (let i = 0; i <= 10; i++) {
//     if (i === 5 || i === 8) {
//         continue;
//     }
//     console.log(i);
// }


// Exception Handling

// let name = "xyz";
// try{
//     console.log(y);
// }catch(err){
//     console.log(`erro occured`);
//     console.log(err.message);
// }


let filename = "abc.txt"
try {
    if (filename.endsWith("txt")) {
        throw new Error("File format not supported");
    }

} catch (error) {
    console.log(error.message);
}




