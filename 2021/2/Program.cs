using System;
using System.IO;
using System.Collections.Generic;

namespace _2
{
	class Program
	{
		static void PartOne(string[] input)
		{
			int depth = 0;
			int pos = 0;
			foreach(var line in input)
			{
				string[] data = line.Split(" ");
				switch (data[0])
				{
					case "up":
						depth -= int.Parse(data[1]);
						break;
					case "down":
						depth += int.Parse(data[1]);
						break;
					case "forward":
						pos += int.Parse(data[1]);
						break;
					default:
						break;
				}

			}
			Console.WriteLine(depth*pos);
		}

		static void PartTwo(string[] input)
		{
			int depth = 0;
			int pos = 0;
			int aim = 0;
			foreach(var line in input)
			{
				string[] data = line.Split(" ");
				switch (data[0])
				{
					case "up":
						aim -= int.Parse(data[1]);
						break;
					case "down":
						aim += int.Parse(data[1]);
						break;
					case "forward":
						pos += int.Parse(data[1]);
						depth += aim*int.Parse(data[1]);
						break;
					default:
						break;
				}

			}
			Console.WriteLine(depth*pos);
		}

		static void Main(string[] args)
		{
			string inputfile = "input";

			string input = System.IO.File.ReadAllText(inputfile);
			string[] lines = input.Trim('\n').Split("\n");
			PartOne(lines);
			PartTwo(lines);
		}
	}
}
