#include <string.h>

#define K1 0x80808080
#define K2 0xfefefeff

size_t (strlen)(const char * str)
{
	size_t len = -1;

	do
		len++;
	while (*str++);

	return len;
}

char * (strcpy)(char * dst, const char * src)
{
	register unsigned char *destb, *fromb;
	register unsigned long w, t, align;

	fromb = (unsigned char *)src;
	destb = (unsigned char *)dst;

	if ((align = ((int)fromb & 3)) != ((int)destb & 3))
		goto bytecopy;

	if (align) {
		if ((*destb = *fromb) == 0)
			return dst;
		for (align = 3 - align; align; align--) {
			if ((*(++destb) = *(++fromb)) == 0)
				return dst;
		}
		++destb;
		++fromb;
	}

	w = *((int *)(fromb));
	t = w + K2;
	t &= ~w;
	t &= K1;
	if (t)
		goto bytecopy;
	destb -= 4;

	do {
		destb += 4;
		*((int *)(destb)) = w;
		fromb += 4;
		w = *((int *)(fromb));
		t = w + K2;
		t &= ~w;
		t &= K1;
		if (t)
			goto adjust;
	} while (1);

adjust:
	destb += 4;
bytecopy:
	if ((*destb = *fromb) == 0)
		return dst;

	do {
		if ((*(++destb) = *(++fromb)) == 0)
			return dst;
	} while (1);

	return dst;
}

char * (strncpy)(char * dst, const char * src, size_t n)
{
	const char * p = src;
	char * q = dst;

	n++;
	while (--n)
		if (!(*q++ = *p++)) {
			while (--n)
				*q++ = 0;
			break;
		}

	return dst;
}

char * (strcat)(char * dst, const char * src)
{
	const char * p = src;
	char * q = dst;

	while (*q++)
		;
	q--;
	while ((*q++ = *p++) != 0)
		;

	return dst;
}

char * (strncat)(char * dst, const char * src, size_t n)
{
	const char * p = src;
	char * q = dst;

	while (*q++)
		;
	q--;
	n++;
	while (--n)
		if (!(*q++ = *p++)) {
			q--;
			break;
		}
	*q = 0;

	return dst;
}

int (strcmp)(const char * str1, const char * str2)
{
	register unsigned char * left = (unsigned char *)str1;
	register unsigned char * right = (unsigned char *)str2;
	unsigned long align, l1, r1, x;

	l1 = *left;
	r1 = *right;
	if (l1 - r1)
		return l1 - r1;

	if ((align = ((int)left & 3)) != ((int)right & 3))
		goto bytecopy;

	if (align) {
		if (l1 == 0)
			return 0;
		for (align = 3 - align; align; align--) {
			l1 = *(++left);
			r1 = *(++right);
			if (l1 - r1)
				return l1 - r1;
			if (l1 == 0)
				return 0;
		}
		left++;
		right++;
	}

	l1 = *(int *)left;
	r1 = *(int *)right;
	x = l1 + K2;
	x &= ~l1;
	if (x & K1)
		goto adjust;

	while (l1 == r1) {
		left += 4;
		right += 4;
		l1 = *(int *)left;
		r1 = *(int *)right;
		x = l1 + K2;
		if (x & K1)
			goto adjust;
	}

	left--;
	right--;
	goto bytecopy;

adjust:
	l1 = *left;
	r1 = *right;
	if (l1 - r1)
		return l1 - r1;

bytecopy:
	if (l1 == 0)
		return 0;

	do {
		l1 = *(++left);
		r1 = *(++right);
		if (l1 - r1)
			return l1 - r1;
		if (l1 == 0)
			return 0;
	} while (1);

	return 0;
}

int (strncmp)(const char * str1, const char * str2, size_t n)
{
	const unsigned char * p1 = (unsigned char *)str1;
	const unsigned char * p2 = (unsigned char *)str2;
	unsigned long c1, c2;

	n++;
	while (--n)
		if ((c1 = *p1++) != (c2 = *p2++))
			return c1 - c2;
		else if (!c1)
			break;

	return 0;
}

char * (strchr)(const char * str, int chr)
{
	const char * p = str;
	char c = chr;
	char ch;

	while ((ch = *p++) != 0)
		if (ch == c)
			return (char *)(p - 1);

	return c ? 0 : (char *)(p - 1);
}

typedef unsigned char char_map[32];

#define set_char_map(map, ch) map[(unsigned char)(ch) >> 3] |= (unsigned char)(1 << ((ch) & 7))
#define tst_char_map(map, ch) (map[(unsigned char)(ch) >> 3] & (unsigned char)(1 << ((ch) & 7)))

size_t (strcspn)(const char * str, const char * set)
{
	const unsigned char * p;
	int c;
	char_map map = {0};

	p = (unsigned char *)set;
	while ((c = *p++) != 0)
		set_char_map(map, c);

	p = (unsigned char *)str;
	while ((c = *p++) != 0)
		if (tst_char_map(map, c))
			break;

	return p - (unsigned char *)str - 1;
}

char * (strstr)(const char * str, const char * pat)
{
	unsigned char * s1 = (unsigned char *)str;
	unsigned char * p1 = (unsigned char *)pat;
	unsigned long firstc, c1, c2;

	if ((pat == 0) || (!(firstc = *p1++)))
		return (char *)str;

	while ((c1 = *s1++) != 0)
		if (c1 == firstc) {
			const unsigned char * s2 = s1;
			const unsigned char * p2 = p1;

			while ((c1 = *s2++) == (c2 = *p2++) && c1)
				;

			if (!c2)
				return (char *)s1 - 1;
		}

	return 0;
}
