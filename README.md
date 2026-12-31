# This is the README.md file for the **github-final-project**
A calculator that calculates simple interest given principal, annual rate of interest and time period in years.

Input:
   p, principal amount
   r, annual rate of interest
   t, time period in years

Output:
   simple interest = p * r * t / 100

## Usage

Run the script and enter the three values when prompted:

```
./simple-interest.sh
```

Example:

```
$ ./simple-interest.sh
Enter the principal:
1000
Enter the rate of interest per year:
5
Enter the time period in years:
2
The simple interest is:
100
```

For the formula and the input rules without being prompted, run:

```
./simple-interest.sh --help
```

`-h` works too. Only non-negative whole numbers are accepted; a missing,
non-numeric or negative value stops the script with a clear error and a
non-zero exit code, and no interest is calculated.
