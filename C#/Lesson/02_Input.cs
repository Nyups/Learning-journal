using System;
// Equivalent of importing libraries in Python or VueJs
// "Console" come from there

namespace GettingInput // idk
{
    class Program
    // This declare a class named Program.
    // A class is essentially a blueprint for creating object,
    // But it can also contain static method like our "Main()"
    {
        static void Main()
        // Entry point of our application
        // When the program launch, execution start here
        //-"static" : The method belong to the class itself, not an instance of the class
        //-"void"   : The method doesn't return a value
        //-"Main"   : The designated application entry point
        //-"()"     : The parentheses contain method parameters. this one has none
        {
            Console.WriteLine("How old are we?");
            // Print text to the console and move to the next line
            string input = Console.ReadLine();
            // Wait for the user to type something and press Enter
            // return the entered text as a string
            // Store it in the "input" variable
            Console.WriteLine($"We are {input} years old!");
            // Print the text with the previous input where "{input} stand" 
        }
    }
}

// [What actually happen we we run this stuff] :
/*

START PROGRAM
     |
     v
Enter Main()
     |
     v
Print "How old are we?"
     |
     v
Wait for user input
     |
     v
User types "27" and presses Enter
     |
     v
Store "27" in variable input
     |
     v
Build interpolated string
     |
     v
Print "We are 27 years old!"
     |
     v
END PROGRAM

*/