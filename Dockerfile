FROM ubuntu:latest

RUN apt-get update
RUN apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n):\n\
  temp = str(n)\n\
  next = int(0)\n\
  thisset = set()\n\
\n\
  while True:\n\
    for i in temp:\n\
      m=int(i)\n\
      next = next+(m*m)\n\
    if(next==1):\n\
      return True\n\
    else:\n\
      temp = str(next)\n\
      next = int(0)\n\
\n\
    if temp in thisset:\n\
      return False\n\
    else :\n\
      thisset.add(temp)\n\

print(isHappy(19))\n\
print(isHappy(2))\n\
"]