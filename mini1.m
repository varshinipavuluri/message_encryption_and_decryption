clc
load data.mat
a='-.-.--';%!
b='.--.-.';%@
c='...-..-';%$
d='...--..';%%
e='...---';%^
f='.-...';%&
g='...--..-';%*
h='-.--.';%(
s='-.--.-';%)
t='..--.-'%_
k='.--.-.'%+
l='-...-'%=
m='---...'%:
n='-.-.-.'%;
o='..--..'%?
p='-..-.';%/
q='-....-'%\
r='.-..-..-'%|
u='........'
z='----.----'
in_text = 'mini project';
fprintf('Input : %s\n',in_text);
text = lower(in_text);
len = length(text);
mor =[];
temp=[];
for i=1:len
if text(i)== ' '
    mor = [mor '/'];
elseif text(i)=='!'
    mor = [mor a ];
elseif text(i)=='@'
    mor = [mor b ];
elseif text(i)=='$'
    mor = [mor c ];
elseif text(i)=='%'
    mor = [mor d ];
elseif text(i)=='^'
    mor = [mor e ];
elseif text(i)=='&'
    mor = [mor f ];
elseif text(i)=='*'
    mor = [mor g ];
elseif text(i)=='('
    mor = [mor h ];
elseif text(i)==')'
    mor = [mor s ];
elseif text(i)=='_'
    mor = [mor t ];
elseif text(i)=='+'
    mor = [mor k ];
elseif text(i)=='='
    mor = [mor l ];
elseif text(i)==':'
    mor = [mor m ];
elseif text(i)==';'
    mor = [mor n ];
elseif text(i)=='?'
    mor = [mor o ];
elseif text(i)=='/'
    mor = [mor p ];
elseif text(i)=='\'
    mor = [mor q ];
elseif text(i)=='|'
    mor = [mor r ];
elseif text(i)=='.'
    mor = [mor u ];
elseif isvarname(text(i))
    mor = [mor getfield(morse,text(i))];
        mor = [mor ' '];
elseif ~isempty(str2num(text(i)))
    mor= [mor getfield(morse,['n',text(i)])];
        mor =[mor ' '];
elseif findstr(text(i),morse.sc)
    mor= [mor char(morse.svc(findstr(text(i),morse.sc)))];
    mor=[mor ' '];
end
end
fprintf('Output: %s\n',mor);

%temp
for i=1:len
if text(i)== ' '
    temp = [temp '/'];
elseif text(i)=='!'
    temp = [temp 'a ' ];
elseif text(i)=='@'
    temp = [temp 'b ' ];
elseif text(i)=='$'
    temp = [temp 'c ' ];
elseif text(i)=='%'
    temp = [temp 'd ' ];
elseif text(i)=='^'
    temp = [temp 'e ' ];
elseif text(i)=='&'
    temp = [temp 'f ' ];
elseif text(i)=='*'
    temp = [temp 'g ' ];
elseif text(i)=='('
    temp = [temp 'h ' ];
elseif text(i)==')'
    temp = [temp 's ' ];
elseif text(i)=='_'
    temp = [temp 't ' ];
elseif text(i)=='+'
    temp = [temp 'k ' ];
elseif text(i)=='='
    temp = [temp 'l ' ];
elseif text(i)==':'
    temp = [temp 'm ' ];
elseif text(i)==';'
    temp = [temp 'n ' ];
elseif text(i)=='?'
    temp = [temp 'o ' ];
elseif text(i)=='/'
    temp = [temp 'p ' ];
elseif text(i)=='\'
    temp = [temp 'q ' ];
elseif text(i)=='|'
    temp = [temp 'r ' ];
elseif text(i)=='.'
    temp = [temp 'u ' ];
elseif isvarname(text(i))
    temp = [temp getfield(morse,text(i))];
        temp = [temp ' '];
elseif ~isempty(str2num(text(i)))
    temp= [temp getfield(morse,['n',text(i)])];
        temp =[temp ' '];
elseif findstr(text(i),morse.sc)
    temp= [temp char(morse.svc(findstr(text(i),morse.sc)))];
    temp=[temp ' '];
end
end


%decode
code = temp';
deco = [];

lcode = [];
for j=1:length(code)
    if(strcmp(code(j),' ')|strcmp(code(j),'/'))
  for i=double('a'):double('z')
    letter = getfield(morse,char(i));
    if strcmp(lcode,letter)
        deco = [deco,char(i)];
    end
  end
  for i=0:9
      numb = getfield(morse,['n',num2str(i)]);
      if strcmp(lcode,numb)
          deco = [deco,num2str(i)];
      end
  end
  for i=1:4
      svc=char(morse.svc(i));
      if strcmp(lcode,svc)
          deco = [deco,morse.sc(i)];
      end
  end
  lcode = [];
    else
        lcode = [lcode code(j)];
    end
    
   if strcmp(code(j),'/')                           %used for space
        deco = [deco ' '];
   elseif strcmp(code(j),'a')
       deco = [deco '!'];
   elseif strcmp(code(j),'b')
       deco = [deco '@'];
   elseif strcmp(code(j),'c')
       deco = [deco '$'];
   elseif strcmp(code(j),'d')
       deco = [deco '%'];
   elseif strcmp(code(j),'e')
       deco = [deco '^'];
   elseif strcmp(code(j),'f')
       deco = [deco '&'];
   elseif strcmp(code(j),'g')
       deco = [deco '*'];
   elseif strcmp(code(j),'h')
       deco = [deco '('];
   elseif strcmp(code(j),'s')
       deco = [deco ')'];
   elseif strcmp(code(j),'t')
       deco = [deco '_'];
   elseif strcmp(code(j),'k')
       deco = [deco '+'];
   elseif strcmp(code(j),'l')
       deco = [deco '='];
   elseif strcmp(code(j),'m')
       deco = [deco ':'];
   elseif strcmp(code(j),'n')
       deco = [deco ';'];
   elseif strcmp(code(j),'o')
       deco = [deco '?'];
   elseif strcmp(code(j),'p')
       deco = [deco '/'];
   elseif strcmp(code(j),'q')
       deco = [deco '\'];
   elseif strcmp(code(j),'r')
       deco = [deco '|'];
   elseif strcmp(code(j),'u')
       deco = [deco '.'];
       
   end
end
fprintf('decoded: %s\n',deco);


%sound
t=0:5000;
Dot = sin(t(1:700));
Dash = sin(t(1:4000));
ssp = zeros(1,2000);
lsp = zeros(1,4000);
nsou = [];
text = mor;
for i=1:length(text)
    if strcmp(text(i),'.')
        nsou = [nsou Dot ssp];
    elseif strcmp(text(i),'-')
        nsou = [nsou Dash ssp];
    elseif strcmp(text(i), ' ')
        nsou = [nsou lsp];
        elseif strcmp(text(i), ' /')
        nsou = [nsou lsp ssp];
    end
end
pp = audioplayer(nsou,11000);
play(pp);





