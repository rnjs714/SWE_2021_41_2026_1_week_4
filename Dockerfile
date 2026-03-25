FROM ubuntu:latest

RUN apt-get update
RUN apt-get install -y python3

CMD ["python3", "-c", "\
def isHappy(n): \n\
  tar = n \n\
  while(True): \n\
    if tar == 4: \n\
      return False \n\
    sum = 0 \n\
    while(tar > 0): \n\
      sum = sum + (tar%10) * (tar%10) \n\
      tar = tar//10 \n\
    if sum == 1: \n\
       return True \n\
    tar = sum \n\
  return False \n\
\n\
print(isHappy(19)) \n\
print(isHappy(2)) \n\
"]