"""Generates lib/src/services/coding/coding_seed.dart.

The expected output of every test case is computed here by a reference
solution, so the seed cannot contain a typo in an answer. Run from the
interviewx_server folder:  python tool/gen_coding_seed.py
This script only runs the reference solutions written below (trusted code).
"""
import itertools
from pathlib import Path

OUT = Path(__file__).resolve().parent.parent / 'lib/src/services/coding/coding_seed.dart'

# ---------------------------------------------------------------- starters
# One starter per input shape and language. Each compiles and runs as is (it
# prints the first value it reads), so "Run" works before the user writes code.
STARTERS = {
    'int': {
        'python': 'n = int(input())\n# TODO: solve and print the answer\nprint(n)\n',
        'javascript': "const lines = require('fs').readFileSync(0, 'utf8').split('\\n');\nconst n = parseInt(lines[0]);\n// TODO: solve and print the answer\nconsole.log(n);\n",
        'java': 'import java.util.*;\n\npublic class Main {\n    public static void main(String[] args) {\n        Scanner in = new Scanner(System.in);\n        int n = in.nextInt();\n        // TODO: solve and print the answer\n        System.out.println(n);\n    }\n}\n',
        'cpp': '#include <bits/stdc++.h>\nusing namespace std;\n\nint main() {\n    int n;\n    cin >> n;\n    // TODO: solve and print the answer\n    cout << n << endl;\n    return 0;\n}\n',
        'c': '#include <stdio.h>\n\nint main(void) {\n    int n;\n    scanf("%d", &n);\n    /* TODO: solve and print the answer */\n    printf("%d\\n", n);\n    return 0;\n}\n',
    },
    'string': {
        'python': 's = input()\n# TODO: solve and print the answer\nprint(s)\n',
        'javascript': "const lines = require('fs').readFileSync(0, 'utf8').split('\\n');\nconst s = lines[0];\n// TODO: solve and print the answer\nconsole.log(s);\n",
        'java': 'import java.util.*;\n\npublic class Main {\n    public static void main(String[] args) {\n        Scanner in = new Scanner(System.in);\n        String s = in.nextLine();\n        // TODO: solve and print the answer\n        System.out.println(s);\n    }\n}\n',
        'cpp': '#include <bits/stdc++.h>\nusing namespace std;\n\nint main() {\n    string s;\n    getline(cin, s);\n    // TODO: solve and print the answer\n    cout << s << endl;\n    return 0;\n}\n',
        'c': '#include <stdio.h>\n#include <string.h>\n\nint main(void) {\n    static char s[100005];\n    fgets(s, sizeof s, stdin);\n    s[strcspn(s, "\\r\\n")] = 0;\n    /* TODO: solve and print the answer */\n    printf("%s\\n", s);\n    return 0;\n}\n',
    },
    'two_strings': {
        'python': 'a = input()\nb = input()\n# TODO: solve and print the answer\nprint(a, b)\n',
        'javascript': "const lines = require('fs').readFileSync(0, 'utf8').split('\\n');\nconst a = lines[0];\nconst b = lines[1];\n// TODO: solve and print the answer\nconsole.log(a, b);\n",
        'java': 'import java.util.*;\n\npublic class Main {\n    public static void main(String[] args) {\n        Scanner in = new Scanner(System.in);\n        String a = in.nextLine();\n        String b = in.nextLine();\n        // TODO: solve and print the answer\n        System.out.println(a + " " + b);\n    }\n}\n',
        'cpp': '#include <bits/stdc++.h>\nusing namespace std;\n\nint main() {\n    string a, b;\n    getline(cin, a);\n    getline(cin, b);\n    // TODO: solve and print the answer\n    cout << a << " " << b << endl;\n    return 0;\n}\n',
        'c': '#include <stdio.h>\n#include <string.h>\n\nint main(void) {\n    static char a[100005], b[100005];\n    fgets(a, sizeof a, stdin);\n    fgets(b, sizeof b, stdin);\n    a[strcspn(a, "\\r\\n")] = 0;\n    b[strcspn(b, "\\r\\n")] = 0;\n    /* TODO: solve and print the answer */\n    printf("%s %s\\n", a, b);\n    return 0;\n}\n',
    },
    # first line "n", second line n integers
    'array': {
        'python': 'n = int(input())\nnums = list(map(int, input().split()))\n# TODO: solve and print the answer\nprint(n)\n',
        'javascript': "const lines = require('fs').readFileSync(0, 'utf8').split('\\n');\nconst n = parseInt(lines[0]);\nconst nums = lines[1].trim().split(/\\s+/).map(Number);\n// TODO: solve and print the answer\nconsole.log(n);\n",
        'java': 'import java.util.*;\n\npublic class Main {\n    public static void main(String[] args) {\n        Scanner in = new Scanner(System.in);\n        int n = in.nextInt();\n        int[] nums = new int[n];\n        for (int i = 0; i < n; i++) nums[i] = in.nextInt();\n        // TODO: solve and print the answer\n        System.out.println(n);\n    }\n}\n',
        'cpp': '#include <bits/stdc++.h>\nusing namespace std;\n\nint main() {\n    int n;\n    cin >> n;\n    vector<int> nums(n);\n    for (int i = 0; i < n; i++) cin >> nums[i];\n    // TODO: solve and print the answer\n    cout << n << endl;\n    return 0;\n}\n',
        'c': '#include <stdio.h>\n\nint main(void) {\n    int n;\n    scanf("%d", &n);\n    int nums[100005];\n    for (int i = 0; i < n; i++) scanf("%d", &nums[i]);\n    /* TODO: solve and print the answer */\n    printf("%d\\n", n);\n    return 0;\n}\n',
    },
    # first line "n x", second line n integers (x is a target or an amount)
    'array_target': {
        'python': 'n, x = map(int, input().split())\nnums = list(map(int, input().split()))\n# TODO: solve and print the answer\nprint(n, x)\n',
        'javascript': "const lines = require('fs').readFileSync(0, 'utf8').split('\\n');\nconst [n, x] = lines[0].trim().split(/\\s+/).map(Number);\nconst nums = lines[1].trim().split(/\\s+/).map(Number);\n// TODO: solve and print the answer\nconsole.log(n, x);\n",
        'java': 'import java.util.*;\n\npublic class Main {\n    public static void main(String[] args) {\n        Scanner in = new Scanner(System.in);\n        int n = in.nextInt();\n        int x = in.nextInt();\n        int[] nums = new int[n];\n        for (int i = 0; i < n; i++) nums[i] = in.nextInt();\n        // TODO: solve and print the answer\n        System.out.println(n + " " + x);\n    }\n}\n',
        'cpp': '#include <bits/stdc++.h>\nusing namespace std;\n\nint main() {\n    int n, x;\n    cin >> n >> x;\n    vector<int> nums(n);\n    for (int i = 0; i < n; i++) cin >> nums[i];\n    // TODO: solve and print the answer\n    cout << n << " " << x << endl;\n    return 0;\n}\n',
        'c': '#include <stdio.h>\n\nint main(void) {\n    int n, x;\n    scanf("%d %d", &n, &x);\n    int nums[100005];\n    for (int i = 0; i < n; i++) scanf("%d", &nums[i]);\n    /* TODO: solve and print the answer */\n    printf("%d %d\\n", n, x);\n    return 0;\n}\n',
    },
    # first line "n", then n lines "a b"
    'intervals': {
        'python': 'n = int(input())\nintervals = [tuple(map(int, input().split())) for _ in range(n)]\n# TODO: solve and print the answer\nfor a, b in intervals:\n    print(a, b)\n',
        'javascript': "const lines = require('fs').readFileSync(0, 'utf8').split('\\n');\nconst n = parseInt(lines[0]);\nconst intervals = [];\nfor (let i = 1; i <= n; i++) intervals.push(lines[i].trim().split(/\\s+/).map(Number));\n// TODO: solve and print the answer\nfor (const [a, b] of intervals) console.log(a, b);\n",
        'java': 'import java.util.*;\n\npublic class Main {\n    public static void main(String[] args) {\n        Scanner in = new Scanner(System.in);\n        int n = in.nextInt();\n        int[][] intervals = new int[n][2];\n        for (int i = 0; i < n; i++) {\n            intervals[i][0] = in.nextInt();\n            intervals[i][1] = in.nextInt();\n        }\n        // TODO: solve and print the answer\n        for (int[] iv : intervals) System.out.println(iv[0] + " " + iv[1]);\n    }\n}\n',
        'cpp': '#include <bits/stdc++.h>\nusing namespace std;\n\nint main() {\n    int n;\n    cin >> n;\n    vector<pair<int, int>> intervals(n);\n    for (auto& p : intervals) cin >> p.first >> p.second;\n    // TODO: solve and print the answer\n    for (auto& p : intervals) cout << p.first << " " << p.second << "\\n";\n    return 0;\n}\n',
        'c': '#include <stdio.h>\n\nint main(void) {\n    int n;\n    scanf("%d", &n);\n    int a[10005], b[10005];\n    for (int i = 0; i < n; i++) scanf("%d %d", &a[i], &b[i]);\n    /* TODO: solve and print the answer */\n    for (int i = 0; i < n; i++) printf("%d %d\\n", a[i], b[i]);\n    return 0;\n}\n',
    },
}

# ------------------------------------------------------- reference solutions

def fizzbuzz(n):
    out = []
    for i in range(1, n + 1):
        out.append('FizzBuzz' if i % 15 == 0 else 'Fizz' if i % 3 == 0 else 'Buzz' if i % 5 == 0 else str(i))
    return '\n'.join(out)

def stairs(n):
    a, b = 1, 1
    for _ in range(n - 1):
        a, b = b, a + b
    return str(b)

def two_sum(target, nums):
    pairs = [(i, j) for i, j in itertools.combinations(range(len(nums)), 2) if nums[i] + nums[j] == target]
    assert len(pairs) == 1, ('two-sum answer must be unique', target, nums, pairs)
    return '%d %d' % pairs[0]

def parens(s):
    st, m = [], {')': '(', ']': '[', '}': '{'}
    for c in s:
        if c in '([{':
            st.append(c)
        elif not st or st.pop() != m[c]:
            return 'false'
    return 'false' if st else 'true'

def palin(s):
    t = [c.lower() for c in s if c.isalnum()]
    return 'true' if t == t[::-1] else 'false'

def anagram(a, b):
    return 'true' if sorted(a) == sorted(b) else 'false'

def bsearch(target, nums):
    assert nums == sorted(nums) and len(set(nums)) == len(nums)
    return str(nums.index(target)) if target in nums else '-1'

def max_sub(nums):
    best = cur = nums[0]
    for v in nums[1:]:
        cur = max(v, cur + v)
        best = max(best, cur)
    return str(best)

def longest(s):
    seen, left, best = {}, 0, 0
    for i, c in enumerate(s):
        if c in seen and seen[c] >= left:
            left = seen[c] + 1
        seen[c] = i
        best = max(best, i - left + 1)
    return str(best)

def merge(iv):
    out = []
    for a, b in sorted(iv):
        if out and a <= out[-1][1]:
            out[-1][1] = max(out[-1][1], b)
        else:
            out.append([a, b])
    return '\n'.join('%d %d' % (a, b) for a, b in out)

def coins(amount, cs):
    INF = amount + 1
    dp = [0] + [INF] * amount
    for a in range(1, amount + 1):
        for c in cs:
            if c <= a:
                dp[a] = min(dp[a], dp[a - c] + 1)
    return str(dp[amount] if dp[amount] != INF else -1)

# ------------------------------------------------------------- challenges
def arr(nums):
    return '%d\n%s\n' % (len(nums), ' '.join(map(str, nums)))

def arr_t(x, nums):
    return '%d %d\n%s\n' % (len(nums), x, ' '.join(map(str, nums)))

def ivs(iv):
    return '%d\n%s\n' % (len(iv), '\n'.join('%d %d' % (a, b) for a, b in iv))

C = []

def add(slug, title, difficulty, tags, shape, statement, samples, hidden):
    C.append(dict(slug=slug, title=title, difficulty=difficulty, tags=tags, shape=shape,
                  statement=statement.strip('\n'), samples=samples, hidden=hidden))

add('fizz-buzz', 'Fizz Buzz', 'beginner', ['math', 'loops'], 'int', '''
Print the numbers from 1 to n, one per line. For multiples of 3 print "Fizz" instead of the number, for multiples of 5 print "Buzz", and for multiples of both print "FizzBuzz".

Input
A single integer n (1 <= n <= 100).

Output
n lines, as described above.

Example
Input: 5
Output:
1
2
Fizz
4
Buzz
''', [('5\n', fizzbuzz(5))], [('1\n', fizzbuzz(1)), ('3\n', fizzbuzz(3)), ('15\n', fizzbuzz(15)), ('30\n', fizzbuzz(30))])

add('reverse-string', 'Reverse a String', 'beginner', ['string'], 'string', '''
Read one line of text and print it reversed.

Input
One line of 1 to 1000 printable characters (spaces are allowed).

Output
The same characters in reverse order.

Example
Input: hello
Output: olleh
''', [('hello\n', 'olleh'), ('InterviewX rocks\n', 'skcor XweivretnI')],
     [('a\n', 'a'), ('racecar\n', 'racecar'), ('Hello, World!\n', '!dlroW ,olleH'), ('12345\n', '54321'), ('a b c\n', 'c b a')])

add('climbing-stairs', 'Climbing Stairs', 'beginner', ['dynamic programming', 'math'], 'int', '''
You are climbing a staircase with n steps. Each time you may climb 1 or 2 steps. In how many distinct ways can you reach the top?

Input
A single integer n (1 <= n <= 45).

Output
The number of distinct ways (it fits in a 32-bit signed integer).

Example
Input: 3
Output: 3
(1+1+1, 1+2 and 2+1)
''', [('2\n', stairs(2)), ('3\n', stairs(3))],
     [('1\n', stairs(1)), ('5\n', stairs(5)), ('10\n', stairs(10)), ('30\n', stairs(30)), ('45\n', stairs(45))])

add('two-sum', 'Two Sum', 'intermediate', ['array', 'hash map'], 'array_target', '''
Given n integers and a target, find the two different positions whose values add up to the target. Exactly one such pair exists.

Input
Line 1: n and target (2 <= n <= 10000).
Line 2: n integers.

Output
The two zero-based positions i and j with i < j, separated by a space.

Example
Input:
4 9
2 7 11 15
Output: 0 1
''', [(arr_t(9, [2, 7, 11, 15]), two_sum(9, [2, 7, 11, 15])), (arr_t(6, [3, 2, 4]), two_sum(6, [3, 2, 4]))],
     [(arr_t(6, [3, 3]), two_sum(6, [3, 3])),
      (arr_t(-1, [-3, 4, 3, 90, -4]), two_sum(-1, [-3, 4, 3, 90, -4])),
      (arr_t(0, [0, 4, 3, 0]), two_sum(0, [0, 4, 3, 0])),
      (arr_t(100, [1, 5, 9, 14, 86, 20]), two_sum(100, [1, 5, 9, 14, 86, 20]))])

add('valid-parentheses', 'Valid Parentheses', 'intermediate', ['stack', 'string'], 'string', '''
A string contains only the characters ( ) [ ] { }. It is valid when every opening bracket is closed by the same kind of bracket, in the correct order.

Input
One non-empty line of at most 10000 bracket characters.

Output
true if the string is valid, otherwise false.

Example
Input: ()[]{}
Output: true
''', [('()[]{}\n', parens('()[]{}')), ('(]\n', parens('(]'))],
     [('([{}])\n', parens('([{}])')), ('((\n', parens('((')), ('([)]\n', parens('([)]')), ('{[]}\n', parens('{[]}')), (')(\n', parens(')('))])

add('valid-palindrome', 'Valid Palindrome', 'intermediate', ['two pointers', 'string'], 'string', '''
Ignoring upper/lower case and every character that is not a letter or digit, decide whether a line of text reads the same forwards and backwards.

Input
One line of 1 to 10000 printable characters.

Output
true or false.

Example
Input: A man, a plan, a canal: Panama
Output: true
''', [('A man, a plan, a canal: Panama\n', palin('A man, a plan, a canal: Panama')), ('race a car\n', palin('race a car'))],
     [('Was it a car or a cat I saw?\n', palin('Was it a car or a cat I saw?')), ('0P\n', palin('0P')), ('No lemon, no melon\n', palin('No lemon, no melon')),
      ('ab\n', palin('ab')), ('!!!\n', palin('!!!'))])

add('valid-anagram', 'Valid Anagram', 'beginner', ['hashing', 'string'], 'two_strings', '''
Two lowercase words are anagrams when one can be rearranged into the other using every letter exactly once.

Input
Line 1: the first word. Line 2: the second word (1 to 10000 lowercase letters each).

Output
true if they are anagrams, otherwise false.

Example
Input:
listen
silent
Output: true
''', [('listen\nsilent\n', anagram('listen', 'silent')), ('rat\ncar\n', anagram('rat', 'car'))],
     [('a\na\n', anagram('a', 'a')), ('ab\na\n', anagram('ab', 'a')), ('anagram\nnagaram\n', anagram('anagram', 'nagaram')), ('aacc\nccac\n', anagram('aacc', 'ccac'))])

add('binary-search', 'Binary Search', 'intermediate', ['binary search', 'array'], 'array_target', '''
Given a sorted list of distinct integers and a target, print the zero-based position of the target, or -1 if it is not in the list. Aim for O(log n).

Input
Line 1: n and target (1 <= n <= 100000).
Line 2: n integers in increasing order.

Output
The position of the target, or -1.

Example
Input:
6 9
-1 0 3 5 9 12
Output: 4
''', [(arr_t(9, [-1, 0, 3, 5, 9, 12]), bsearch(9, [-1, 0, 3, 5, 9, 12])), (arr_t(2, [-1, 0, 3, 5, 9, 12]), bsearch(2, [-1, 0, 3, 5, 9, 12]))],
     [(arr_t(5, [5]), bsearch(5, [5])), (arr_t(4, [5]), bsearch(4, [5])), (arr_t(-1, [-1, 0, 3, 5, 9, 12]), bsearch(-1, [-1, 0, 3, 5, 9, 12])),
      (arr_t(12, [-1, 0, 3, 5, 9, 12]), bsearch(12, [-1, 0, 3, 5, 9, 12])), (arr_t(77, list(range(0, 200, 7))), bsearch(77, list(range(0, 200, 7))))])

add('maximum-subarray', 'Maximum Subarray', 'intermediate', ['dynamic programming', 'array'], 'array', '''
Find the contiguous, non-empty part of an array with the largest sum and print that sum.

Input
Line 1: n (1 <= n <= 100000).
Line 2: n integers between -10000 and 10000.

Output
The largest possible sum.

Example
Input:
9
-2 1 -3 4 -1 2 1 -5 4
Output: 6
(the part 4 -1 2 1)
''', [(arr([-2, 1, -3, 4, -1, 2, 1, -5, 4]), max_sub([-2, 1, -3, 4, -1, 2, 1, -5, 4])), (arr([1]), max_sub([1]))],
     [(arr([5, 4, -1, 7, 8]), max_sub([5, 4, -1, 7, 8])), (arr([-3, -2, -1]), max_sub([-3, -2, -1])), (arr([-2, -1]), max_sub([-2, -1])),
      (arr([8, -19, 5, -4, 20]), max_sub([8, -19, 5, -4, 20])), (arr([0, 0, 0]), max_sub([0, 0, 0]))])

add('longest-substring', 'Longest Substring Without Repeating Characters', 'intermediate', ['sliding window', 'string'], 'string', '''
Find the length of the longest part of a string (a substring, so the characters are next to each other) in which no character appears twice.

Input
One non-empty line of at most 100000 letters, digits or symbols (no spaces).

Output
The length of the longest such substring.

Example
Input: abcabcbb
Output: 3
(the substring abc)
''', [('abcabcbb\n', longest('abcabcbb')), ('bbbbb\n', longest('bbbbb'))],
     [('pwwkew\n', longest('pwwkew')), ('au\n', longest('au')), ('dvdf\n', longest('dvdf')), ('abba\n', longest('abba')), ('tmmzuxt\n', longest('tmmzuxt'))])

add('merge-intervals', 'Merge Intervals', 'advanced', ['sorting', 'intervals'], 'intervals', '''
Given a list of intervals [start, end], merge every group of overlapping intervals (intervals that only touch, like [1,4] and [4,5], also merge). Print the result sorted by start.

Input
Line 1: n (1 <= n <= 10000).
Next n lines: two integers start end with start <= end.

Output
The merged intervals, one per line as "start end".

Example
Input:
4
1 3
2 6
8 10
15 18
Output:
1 6
8 10
15 18
''', [(ivs([(1, 3), (2, 6), (8, 10), (15, 18)]), merge([(1, 3), (2, 6), (8, 10), (15, 18)])), (ivs([(1, 4), (4, 5)]), merge([(1, 4), (4, 5)]))],
     [(ivs([(1, 4), (0, 4)]), merge([(1, 4), (0, 4)])), (ivs([(1, 4), (2, 3)]), merge([(1, 4), (2, 3)])),
      (ivs([(5, 6), (1, 2), (3, 4)]), merge([(5, 6), (1, 2), (3, 4)])), (ivs([(2, 3), (4, 5), (6, 7), (8, 9), (1, 10)]), merge([(2, 3), (4, 5), (6, 7), (8, 9), (1, 10)])),
      (ivs([(7, 7)]), merge([(7, 7)]))])

add('coin-change', 'Coin Change', 'advanced', ['dynamic programming'], 'array_target', '''
You have coins of several values (each value may be used any number of times). Find the fewest coins that make exactly the given amount, or print -1 if it is impossible.

Input
Line 1: n (number of coin values, 1 <= n <= 12) and amount (0 <= amount <= 10000).
Line 2: n positive integers, the coin values.

Output
The smallest number of coins, or -1.

Example
Input:
3 11
1 2 5
Output: 3
(5 + 5 + 1)
''', [(arr_t(11, [1, 2, 5]), coins(11, [1, 2, 5])), (arr_t(3, [2]), coins(3, [2]))],
     [(arr_t(0, [1]), coins(0, [1])), (arr_t(7, [2, 4, 6]), coins(7, [2, 4, 6])), (arr_t(27, [1, 5, 10, 25]), coins(27, [1, 5, 10, 25])),
      (arr_t(6249, [186, 419, 83, 408]), coins(6249, [186, 419, 83, 408])), (arr_t(100, [3, 7]), coins(100, [3, 7]))])

# ----------------------------------------------------------------- emit
def dq(s):
    s = s.replace('\\', '\\\\').replace('"', '\\"').replace('$', '\\$').replace('\r', '\\r').replace('\t', '\\t').replace('\n', '\\n')
    return '"' + s + '"'

def tests(lst):
    return '[' + ', '.join('CodingTestCase(input: %s, expectedOutput: %s)' % (dq(i), dq(o)) for i, o in lst) + ']'

lines = [
    '// GENERATED by tool/gen_coding_seed.py. Do not edit by hand: change the generator and run it again.',
    '// Expected outputs are computed by reference solutions in the generator.',
    "import '../../generated/protocol.dart';",
    '',
    '/// The built-in coding challenges. Every one reads standard input and writes',
    '/// standard output, so the same tests work for every language.',
    'List<CodingChallenge> builtInCodingChallenges() => [',
]
for c in C:
    st = STARTERS[c['shape']]
    lines.append('      CodingChallenge(')
    lines.append('        slug: %s,' % dq(c['slug']))
    lines.append('        title: %s,' % dq(c['title']))
    lines.append('        statement: %s,' % dq(c['statement']))
    lines.append('        difficulty: Difficulty.%s,' % c['difficulty'])
    lines.append('        tags: [%s],' % ', '.join(dq(t) for t in c['tags']))
    lines.append('        starterCode: {')
    for lang in ('python', 'javascript', 'java', 'cpp', 'c'):
        lines.append('          %s: %s,' % (dq(lang), dq(st[lang])))
    lines.append('        },')
    lines.append('        sampleTests: %s,' % tests(c['samples']))
    lines.append('        hiddenTests: %s,' % tests(c['hidden']))
    lines.append('      ),')
lines.append('    ];')
lines.append('')
OUT.write_text('\n'.join(lines), encoding='utf-8')
print('wrote', OUT, len(C), 'challenges')
