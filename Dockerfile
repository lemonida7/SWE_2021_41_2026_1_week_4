FROM ubuntu

RUN apt-get update && apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n):\n\
  visit = set()\n\
\n\
  while n != 1:\n\
    if n in visit:\n\
      return False\n\
    visit.add(n)\n\
\n\
    total = 0\n\
    while n > 0:\n\
      a = n%10\n\
      total += a*a\n\
      n//=10\n\
    n = total\n\
  return True\n\
\n\
print(isHappy(19))\n\
print(isHappy(2))\n\
"]