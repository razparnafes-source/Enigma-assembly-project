using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace RotorWiring
{
    class Program
    {
        static void Main(string[] args)
        {
            Random rnd = new Random();
            int wire, n;
            int[] rotor = new int[26];
            int[] abc = new int[26];
            int[] ReverseRotor = new int[26];
            int[] Reflector = new int[26];
            for (int i = 0; i < 26; i++)
            {
                abc[i] = i + 97;
            }
            for (int c = 0; c < 3; c++)
            {
                Console.Write("r"+(c+1)+" db ");
                for (int i = 0; i < 26; i++)
                {
                    wire = rnd.Next(26);
                    rotor[i] = wire;
                    for (int j = 0; j < i; j++)
                    {
                        if ((rotor[i] + abc[i]) % 26 == (rotor[j] + abc[j]) % 26 && i != j)
                        {
                            wire = rnd.Next(26);
                            rotor[i] = wire;
                            j = -1;
                        }
                    }
                    Console.Write(wire + ", ");
                }
                Console.WriteLine();
                Console.WriteLine();
                Console.WriteLine();
                Console.WriteLine();
                Console.WriteLine();
                Console.Write("rev" + (c + 1) + " db ");
                for (int i = 0; i < 26; i++)
                {
                    n = rotor[i] + abc[i] - 97;
                    if (n > 25)
                    {
                        n = n % 26;
                    }
                    ReverseRotor[n] = 26 - rotor[i];
                }
                for (int i = 0; i < 26; i++)
                {
                    Console.Write(ReverseRotor[i]+", ");
                }
                Console.WriteLine();
                Console.WriteLine();
                Console.WriteLine();
                Console.WriteLine();
                Console.WriteLine();
            }
            for (int i = 0; i < 26; i++)
            {
                Reflector[i] = -1;
            }
            for (int i = 0; i < 26; i++)
            {
                if (Reflector[i] == -1)
                {
                    wire = rnd.Next(26);
                    Reflector[i] = wire;
                    n = Reflector[i] + abc[i] - 97;
                    if (n > 25)
                    {
                        n = n % 26;
                    }
                    Reflector[n] = 26 - Reflector[i];
                }
            }
            Console.Write("reflect db ");
            for (int i = 0; i < 26; i++)
            {
                Console.Write(Reflector[i] + ", ");
            }
            Console.WriteLine();
            Console.WriteLine();
        }
    }
}
