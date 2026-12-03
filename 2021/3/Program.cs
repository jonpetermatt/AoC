using System;

namespace _3
{
    class Program
    {
        static void PartOne(string[] lines)
        {
            string gammaRate = "";
            string epsilonRate = "";
            UInt64 gamma = 0;
            UInt64 epsilon = 0;
            for (var i = 0; i < lines[0].Length; i++)
            {
                int zero = 0;
                int one = 0;
                foreach (var line in lines)
                {
                    if (line[i] == '1')
                    {
                        one++;
                    }
                    else
                    {
                        zero++;
                    }
                }
                if (one > zero)
                {
                    gammaRate += '1';
                    epsilonRate += '0';
                }
                else
                {
                    gammaRate += '0';
                    epsilonRate += '1';
                }

            }

	    Console.WriteLine(gammaRate);
	    Console.WriteLine(epsilonRate);
            gamma = Convert.ToUInt64(gammaRate, 2);
            epsilon = Convert.ToUInt64(epsilonRate, 2);
            Console.WriteLine(gamma * epsilon);

        }

        static void Main(string[] args)
        {
            string inputFile = "3-1000001-100.in";

            string input = System.IO.File.ReadAllText(inputFile).Trim('\n');
            string[] lines = input.Split("\n");
            PartOne(lines);

        }
    }
}
