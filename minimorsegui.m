function varargout = minimorsegui(varargin)
% MINIMORSEGUI MATLAB code for minimorsegui.fig
%      MINIMORSEGUI, by itself, creates a new MINIMORSEGUI or raises the existing
%      singleton*.
%
%      H = MINIMORSEGUI returns the handle to a new MINIMORSEGUI or the handle to
%      the existing singleton*.
%
%      MINIMORSEGUI('CALLBACK',hObject,eventData,handles,...) calls the local
%      function named CALLBACK in MINIMORSEGUI.M with the given input arguments.
%
%      MINIMORSEGUI('Property','Value',...) creates a new MINIMORSEGUI or raises the
%      existing singleton*.  Starting from the left, property value pairs are
%      applied to the GUI before minimorsegui_OpeningFcn gets called.  An
%      unrecognized property name or invalid value makes property application
%      stop.  All inputs are passed to minimorsegui_OpeningFcn via varargin.
%
%      *See GUI Options on GUIDE's Tools menu.  Choose "GUI allows only one
%      instance to run (singleton)".
%
% See also: GUIDE, GUIDATA, GUIHANDLES

% Edit the above text to modify the response to help minimorsegui

% Last Modified by GUIDE v2.5 19-Oct-2024 14:06:03

% Begin initialization code - DO NOT EDIT
gui_Singleton = 1;
gui_State = struct('gui_Name',       mfilename, ...
                   'gui_Singleton',  gui_Singleton, ...
                   'gui_OpeningFcn', @minimorsegui_OpeningFcn, ...
                   'gui_OutputFcn',  @minimorsegui_OutputFcn, ...
                   'gui_LayoutFcn',  [] , ...
                   'gui_Callback',   []);
if nargin && ischar(varargin{1})
    gui_State.gui_Callback = str2func(varargin{1});
end

if nargout
    [varargout{1:nargout}] = gui_mainfcn(gui_State, varargin{:});
else
    gui_mainfcn(gui_State, varargin{:});
end
% End initialization code - DO NOT EDIT


% --- Executes just before minimorsegui is made visible.
function minimorsegui_OpeningFcn(hObject, ~, handles, varargin)
% This function has no output args, see OutputFcn.
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
% varargin   command line arguments to minimorsegui (see VARARGIN)

% Choose default command line output for minimorsegui
handles.output = hObject;

% Update handles structure
guidata(hObject, handles);

% UIWAIT makes minimorsegui wait for user response (see UIRESUME)
% uiwait(handles.figure1);


% --- Outputs from this function are returned to the command line.
function varargout = minimorsegui_OutputFcn(~, ~, handles) 
% varargout  cell array for returning output args (see VARARGOUT);
% hObject    handle to figure
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)

% Get default command line output from handles structure
varargout{1} = handles.output;
set(handles.pushbutton4,'visible','off'); 
set(handles.pushbutton5,'visible','off'); 



% --- Executes on button press in pushbutton2.
function text2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
function text2_CreateFcn(hObject, eventdata, handles)
if ispc && isequal (get(hObject,'BackgroundColor'),get(0,'defaultUicontrolBackgroundColor'))
    set(hObject,'BackgroundColor','white');
end


% --- Executes on button press in text3.
function text3_Callback(hObject, eventdata, handles)
% hObject    handle to text3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
function text3_CreateFcn(hObject, eventdata, handles)

if lspc && lsequal(get(hObject,'BackgroundColor'),get(0,'defaultUicontrolBackgroundColor')),set(hObject,'BackgroundColor','white');
end

% --- Executes on button press in pushbutton2.
function pushbutton2_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton2 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global morse_code;
set(handles.pushbutton4,'visible','on');
set(handles.pushbutton5,'visible','on','Enable','off');
textc=get(handles.text2,'string');
load data.mat
text=lower(textc);
len=length(text);
mor=[];
for i=1:len
    if text(i)==' '
        mor=[mor '/'];
    elseif text(i)=='@'
        mor=[mor '.--.-.'];
    elseif text(i)=='#'
        mor=[mor '----.----'];
    elseif text(i)=='$'
        mor=[mor '...-..-'];
    elseif text(i)=='%'
        mor=[mor '...--..'];
    elseif text(i)=='^'
        mor=[mor '...---'];
    elseif text(i)=='&'
        mor=[mor '.-...'];
    elseif text(i)=='*'
        mor=[mor '...--..-'];
    elseif text(i)=='('
        mor=[mor '-.--.'];
    elseif text(i)==')'
        mor=[mor '-.--.-'];
    elseif text(i)=='_'
        mor=[mor '..--.-'];
    elseif text(i)=='+'
        mor=[mor '.--.-.'];
    elseif text(i)=='='
        mor=[mor '-...-'];
    elseif text(i)==':'
        mor=[mor '---...'];
    elseif text(i)==';'
        mor=[mor '-.-.-.'];
    elseif text(i)=='?'
        mor=[mor '..--..'];
    elseif text(i)=='/'
        mor=[mor '-..-.'];
    elseif text(i)=='\'
        mor=[mor '-...-'];
    elseif text(i)=='|'
        mor=[mor '.-..-..- '];
       
    else if isvarname(text(i))
            mor=[mor getfield(morse,text(i))];
            mor=[mor ' '];
        else if ~isempty(str2num(text(i)))
                mor=[mor getfield(morse,['n' text(i)])];
                mor=[mor ' '];
            else if findstr(text(i),morse.sc)
                    mor=[mor char(morse.svc(findstr(text(i),morse.sc)))];
                    mor=[mor ' '];
                end
            end
        end
    end
end
            set(handles.text3,'string',mor);
            morse_code=mor;
   function pushbutton3_Callback(hObject, eventdata, handles)
% hObject    handle to pushbutton3 (see GCBO)
% eventdata  reserved - to be defined in a future version of MATLAB
% handles    structure with handles and user data (see GUIDATA)
global morse_code;
set(handles.pushbutton4,'visible','on');
set(handles.pushbutton5,'Enable','on');
load data.mat
code=get(handles.text2,'string');
morse_code=code;
deco=[];
code=[code ' '];
lcode=[];
for j=1:length(code)
    if strcmp(code(j),' ')||strcmp(code(j),'/')
        for i=double('a'):double('z')
            letter=getfield(morse,char(i));
            if strcmp(lcode,letter)
                %fprintf(char(i));
                deco=[deco char(i)];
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
      for i=1
      if strcmp(lcode,'-.-.--')
                deco=[deco '!'];
              elseif strcmp(lcode,'-.-.--.-')
            deco= [deco '!a' ];
        elseif strcmp(lcode,'-.-.---...')
            deco= [deco '!b' ];
        elseif strcmp(lcode,'-.-.---.-.')
            deco= [deco '!c' ];
        elseif strcmp(lcode,'-.-.---..')
            deco= [deco '!d' ];
        elseif strcmp(lcode,'-.-.--.')
            deco= [deco '!e' ];
        elseif strcmp(lcode,'-.-.--..-.')
            deco=[deco '!f' ];
        elseif strcmp(lcode,'-.-.----.')
            deco= [deco '!g' ];
        elseif strcmp(lcode,'-.-.--....')
            deco= [deco '!h' ];
        elseif strcmp(lcode,'-.-.--..')
            deco= [deco '!i' ];
        elseif strcmp(lcode,'-.-.--.---')
            deco= [deco '!j' ];
        elseif strcmp(lcode,'-.-.---.-')
            deco= [deco '!k' ];
        elseif strcmp(lcode,'-.-.--.-..')
            deco= [deco '!l' ];
        elseif strcmp(lcode,'-.-.----')
            deco= [deco '!m' ];
        elseif strcmp(lcode,'-.-.---.')
            deco= [deco '!n' ];
        elseif strcmp(lcode,'-.-.-----')
            deco= [deco '!o' ];
        elseif strcmp(lcode,'-.-.--.--.')
            deco= [deco '!p' ];
        elseif strcmp(lcode,'-.-.----.-')
            deco= [deco '!q' ];
        elseif strcmp(lcode,'-.-.--.-.')
            deco= [deco '!r' ];
        elseif strcmp(lcode,'-.-.--...')
            deco= [deco '!s' ];
        elseif strcmp(lcode,'-.-.---')
            deco= [deco '!t' ];
        elseif strcmp(lcode,'-.-.--..-')
            deco= [deco '!u' ];
        elseif strcmp(lcode,'-.-.--...-')
            deco= [deco '!v' ];
        elseif strcmp(lcode,'-.-.--.--')
            deco= [deco '!w' ];
        elseif strcmp(lcode,'-.-.---..-')
            deco= [deco '!x' ];
        elseif strcmp(lcode,'-.-.---.--')
            deco= [deco '!y' ];
        elseif strcmp(lcode,'-.-.----..')
            deco= [deco '!z' ];
        elseif strcmp(lcode,'-.-.---.-.--')
            deco= [deco '!!' ];
        elseif strcmp(lcode,'-.-.--.--.-.')
            deco= [deco '!@' ];
        elseif strcmp(lcode,'-.-.------.----')
            deco= [deco '!#' ];
        elseif strcmp(lcode,'-.-.--...-..-')
            deco= [deco '!$' ];
        elseif strcmp(lcode,'-.-.--...--..')
            deco= [deco '!%' ];
        elseif strcmp(lcode,'-.-.--...---')
            deco= [deco '!^' ];
        elseif strcmp(lcode,'-.-.--.-...')
            deco= [deco '!&' ];
        elseif strcmp(lcode,'-.-.--...--..-')
            deco= [deco '!*' ];
        elseif strcmp(lcode,'-.-.---.--.')
            deco= [deco '!(' ];
        elseif strcmp(lcode,'-.-.---.--.-')
            deco= [deco '!)' ];
        elseif strcmp(lcode,'-.-.--..--.-')
            deco= [deco '!_' ];
        elseif strcmp(lcode,'-.-.--.--.-.')
            deco= [deco '!+' ];
        elseif strcmp(lcode,'-.-.---...-')
            deco= [deco '!=' ];
        elseif strcmp(lcode,'-.-.-----...')
            deco= [deco '!:' ];
        elseif strcmp(lcode,'-.-.---.-.-.')
            deco= [deco '!;' ];
        elseif strcmp(lcode,'-.-.--..--..')
            deco= [deco '!?' ];
        elseif strcmp(lcode,'-.-.---..-.')
            deco= [deco '!/' ];
        elseif strcmp(lcode,'-.-.---....-')
            deco= [deco '!\' ];
        elseif strcmp(lcode,'-.-.---..-..-')
            deco= [deco '!|' ];
        elseif strcmp(lcode,'.--.-.')
            deco= [deco '@' ];
        elseif strcmp(lcode,'.--.-..-')
            deco= [deco '@a' ];
        elseif strcmp(lcode,'.--.-.-...')
            deco= [deco '@b' ];
        elseif strcmp(lcode,'.--.-.-.-.')
            deco= [deco '@c' ];
        elseif strcmp(lcode,'.--.-.-..')
            deco= [deco '@d' ];
        elseif strcmp(lcode,'.--.-..')
            deco= [deco '@e' ];
        elseif strcmp(lcode,'.--.-...-.')
            deco=[deco '@f' ];
        elseif strcmp(lcode,'.--.-.--.')
            deco= [deco '@g' ];
        elseif strcmp(lcode,'.--.-.....')
            deco= [deco '@h' ];
        elseif strcmp(lcode,'.--.-...')
            deco= [deco '@i' ];
        elseif strcmp(lcode,'.--.-..---')
            deco= [deco '@j' ];
        elseif strcmp(lcode,'.--.-.-.-')
            deco= [deco '@k' ];
        elseif strcmp(lcode,'.--.-..-..')
            deco= [deco '@l' ];
        elseif strcmp(lcode,'.--.-.--')
            deco= [deco '@m' ];
        elseif strcmp(lcode,'.--.-.-.')
            deco= [deco '@n' ];
        elseif strcmp(lcode,'.--.-.---')
            deco= [deco '@o' ];
        elseif strcmp(lcode,'.--.-..--.')
            deco= [deco '@p' ];
        elseif strcmp(lcode,'.--.-.--.-')
            deco= [deco '@q' ];
        elseif strcmp(lcode,'.--.-..-.')
            deco= [deco '@r' ];
        elseif strcmp(lcode,'.--.-....')
            deco= [deco '@s' ];
        elseif strcmp(lcode,'.--.-.-')
            deco= [deco '@t' ];
        elseif strcmp(lcode,'.--.-...-')
            deco= [deco '@u' ];
        elseif strcmp(lcode,'.--.-....-')
            deco= [deco '@v' ];
        elseif strcmp(lcode,'.--.-..--')
            deco= [deco '@w' ];
        elseif strcmp(lcode,'.--.-.-..-')
            deco= [deco '@x' ];
        elseif strcmp(lcode,'.--.-.-.--')
            deco= [deco '@y' ];
        elseif strcmp(lcode,'.--.-.--..')
            deco= [deco '@z' ];
        elseif strcmp(lcode,'.--.-.-.-.--')
            deco= [deco '@!' ];
        elseif strcmp(lcode,'.--.-..--.-.')
            deco= [deco '@@' ];
        elseif strcmp(lcode,'.--.-.----.----')
            deco= [deco '@#' ];
        elseif strcmp(lcode,'.--.-....-..-')
            deco= [deco '@$' ];
        elseif strcmp(lcode,'.--.-....--..')
            deco= [deco '@%' ];
        elseif strcmp(lcode,'.--.-....---')
            deco= [deco '@^' ];
        elseif strcmp(lcode,'.--.-..-...')
            deco= [deco '@&' ];
        elseif strcmp(lcode,'.--.-....--..-')
            deco= [deco '@*' ];
        elseif strcmp(lcode,'.--.-.-.--.')
            deco= [deco '@(' ];
        elseif strcmp(lcode,'.--.-.-.--.-')
            deco= [deco '@)' ];
        elseif strcmp(lcode,'.--.-...--.-')
            deco= [deco '@_' ];
        elseif strcmp(lcode,'.--.-..--.-.')
            deco= [deco '@+' ];
        elseif strcmp(lcode,'.--.-.-...-')
            deco= [deco '@=' ];
        elseif strcmp(lcode,'.--.-.---...')
            deco= [deco '@:' ];
        elseif strcmp(lcode,'.--.-.-.-.-.')
            deco= [deco '@;' ];
        elseif strcmp(lcode,'.--.-...--..')
            deco= [deco '@?' ];
        elseif strcmp(lcode,'.--.-.-..-.')
            deco= [deco '@/' ];
        elseif strcmp(lcode,'.--.-.-....-')
            deco= [deco '@\' ];
        elseif strcmp(lcode,'.--.-.-..-..-')
            deco= [deco '@|' ];
        elseif strcmp(lcode,'...-..-')
            deco= [deco '$' ];
        elseif strcmp(lcode,'...-..-.-')
            deco= [deco '$a' ];
        elseif strcmp(lcode,'...-..-..')
            deco= [deco '$b' ];
        elseif strcmp(lcode,'...-..--.-.')
            deco= [deco '$c' ];
        elseif strcmp(lcode,'...-..--..')
            deco= [deco '$d' ];
        elseif strcmp(lcode,'...-..-.')
            deco= [deco '$e' ];
        elseif strcmp(lcode,'...-..-..-.')
            deco=[deco '$f' ];
        elseif strcmp(lcode,'...-..---.')
            deco= [deco '$g' ];
        elseif strcmp(lcode,'...-..-....')
            deco= [deco '$h' ];
        elseif strcmp(lcode,'...-..-..')
            deco= [deco '$i' ];
        elseif strcmp(lcode,'...-..-.---')
            deco= [deco '$j' ];
        elseif strcmp(lcode,'...-..--.-')
            deco= [deco '$k' ];
        elseif strcmp(lcode,'...-..-.-..')
            deco= [deco '$l' ];
        elseif strcmp(lcode,'...-..---')
            deco= [deco '$m' ];
        elseif strcmp(lcode,'...-..--.')
            deco= [deco '$n' ];
        elseif strcmp(lcode,'...-..----')
            deco= [deco '$o' ];
        elseif strcmp(lcode,'...-..-.--.')
            deco= [deco '$p' ];
        elseif strcmp(lcode,'...-..---.-')
            deco= [deco '$q' ];
        elseif strcmp(lcode,'...-..-.-.')
            deco= [deco '$r' ];
        elseif strcmp(lcode,'...-..-...')
            deco= [deco '$s' ];
        elseif strcmp(lcode,'...-..--')
            deco= [deco '$t' ];
        elseif strcmp(lcode,'...-..-..-')
            deco= [deco '$u' ];
        elseif strcmp(lcode,'...-..-...-')
            deco= [deco '$v' ];
        elseif strcmp(lcode,'...-..-.--')
            deco= [deco '$w' ];
        elseif strcmp(lcode,'...-..--..-')
            deco= [deco '$x' ];
        elseif strcmp(lcode,'...-..--.--')
            deco= [deco '$y' ];
        elseif strcmp(lcode,'...-..---..')
            deco= [deco '$z' ];
        elseif strcmp(lcode,'...-..--.-.--')
            deco= [deco '$!' ];
        elseif strcmp(lcode,'...-..-.--.-.')
            deco= [deco '$@' ];
        elseif strcmp(lcode,'...-..-----.----')
            deco= [deco '$#' ];
        elseif strcmp(lcode,'...-..-...-..-')
            deco= [deco '$$' ];
        elseif strcmp(lcode,'....-..-...--..')
            deco= [deco '$%' ];
        elseif strcmp(lcode,'...-..-...---')
            deco= [deco '$^' ];
        elseif strcmp(lcode,'...-..-.-...')
            deco= [deco '$&' ];
        elseif strcmp(lcode,'...-..-...--..-')
            deco= [deco '$*' ];
        elseif strcmp(lcode,'...-..--.--.')
            deco= [deco '$(' ];
        elseif strcmp(lcode,'...-..--.--.-')
            deco= [deco '$)' ];
        elseif strcmp(lcode,'...-..-..--.-')
            deco= [deco '$_' ];
        elseif strcmp(lcode,'...-..-.--.-.')
            deco= [deco '$+' ];
        elseif strcmp(lcode,'...-..-..-')
            deco= [deco '$=' ];
        elseif strcmp(lcode,'...-..----...')
            deco= [deco '$:' ];
        elseif strcmp(lcode,'...-..--.-.-.')
            deco= [deco '$;' ];
        elseif strcmp(lcode,'...-..-..--..')
            deco= [deco '$?' ];
        elseif strcmp(lcode,'...-..--..-.')
            deco= [deco '$/' ];
        elseif strcmp(lcode,'...-..--....-')
            deco= [deco '$\' ];
        elseif strcmp(lcode,'...-..--..-..-')
            deco= [deco '$|' ];
        elseif strcmp(lcode,'...--..')
            deco= [deco '%' ];
        elseif strcmp(lcode,'...--...-')
            deco= [deco '%a' ];
        elseif strcmp(lcode,'...--....')
            deco= [deco '%b' ];
        elseif strcmp(lcode,'...--..-.-.')
            deco= [deco '%c' ];
        elseif strcmp(lcode,'...--..-..')
            deco= [deco '%d' ];
        elseif strcmp(lcode,'...--...')
            deco= [deco '%e' ];
        elseif strcmp(lcode,'...--....-.')
            deco=[deco '%f' ];
        elseif strcmp(lcode,'...--..--.')
            deco= [deco '%g' ];
        elseif strcmp(lcode,'...--......')
            deco= [deco '%h' ];
        elseif strcmp(lcode,'...--....')
            deco= [deco '%i' ];
        elseif strcmp(lcode,'...--...---')
            deco= [deco '%j' ];
        elseif strcmp(lcode,'...--..-.-')
            deco= [deco '%k' ];
        elseif strcmp(lcode,'...--...-..')
            deco= [deco '%l' ];
        elseif strcmp(lcode,'...--..--')
            deco= [deco '%m' ];
        elseif strcmp(lcode,'...--..-.')
            deco= [deco '%n' ];
        elseif strcmp(lcode,'...--..---')
            deco= [deco '%o' ];
        elseif strcmp(lcode,'...--...--.')
            deco= [deco '%p' ];
        elseif strcmp(lcode,'...--..--.-')
            deco= [deco '%q' ];
        elseif strcmp(lcode,'...--...-.')
            deco= [deco '%r' ];
        elseif strcmp(lcode,'...--.....')
            deco= [deco '%s' ];
        elseif strcmp(lcode,'...--..-')
            deco= [deco '%t' ];
        elseif strcmp(lcode,'...--....-')
            deco= [deco '%u' ];
        elseif strcmp(lcode,'...--.....-')
            deco= [deco '%v' ];
        elseif strcmp(lcode,'...-..-.--')
            deco= [deco '%w' ];
        elseif strcmp(lcode,'...--..-..-')
            deco= [deco '%x' ];
        elseif strcmp(lcode,'...--..-.--')
            deco= [deco '%y' ];
        elseif strcmp(lcode,'...--..--..')
            deco= [deco '%z' ];
        elseif strcmp(lcode,'...--..-.-.--')
            deco= [deco '%!' ];
        elseif strcmp(lcode,'...--...--.-.')
            deco= [deco '%@' ];
        elseif strcmp(lcode,'...--..----.----')
            deco= [deco '%#' ];
        elseif strcmp(lcode,'...--.....-..-')
            deco= [deco '%$' ];
        elseif strcmp(lcode,'...--.....--..')
            deco= [deco '%%' ];
        elseif strcmp(lcode,'...--.....---')
            deco= [deco '%^' ];
        elseif strcmp(lcode,'...--...-...')
            deco= [deco '%&' ];
        elseif strcmp(lcode,'...--.....--..-')
            deco= [deco '%*' ];
        elseif strcmp(lcode,'...--..-.--.')
            deco= [deco '%(' ];
        elseif strcmp(lcode,'...--..-.--.-')
            deco= [deco '%)' ];
        elseif strcmp(lcode,'...--....--.-')
            deco= [deco '%_' ];
        elseif strcmp(lcode,'...--...--.-.')
            deco= [deco '%+' ];
        elseif strcmp(lcode,'...--....-')
            deco= [deco '%=' ];
        elseif strcmp(lcode,'...--..---...')
            deco= [deco '%:' ];
        elseif strcmp(lcode,'...--..-.-.-.')
            deco= [deco '%;' ];
        elseif strcmp(lcode,'...--....--..')
            deco= [deco '%?' ];
        elseif strcmp(lcode,'...--..-..-.')
            deco= [deco '%/' ];
        elseif strcmp(lcode,'...--..-....-')
            deco= [deco '%\' ];
        elseif strcmp(lcode,'...--..-..-..-')
            deco= [deco '%|' ];
        elseif strcmp(lcode,'...---')
            deco= [deco '^' ];
        elseif strcmp(lcode,'...---.-')
            deco= [deco '^a' ];
        elseif strcmp(lcode,'...---..')
            deco= [deco '^b' ];
        elseif strcmp(lcode,'...----.-.')
            deco= [deco '^c' ];
        elseif strcmp(lcode,'...----..')
            deco= [deco '^d' ];
        elseif strcmp(lcode,'...---.')
            deco= [deco '^e' ];
        elseif strcmp(lcode,'...---..-.')
            deco=[deco '^f' ];
        elseif strcmp(lcode,'...-----.')
            deco= [deco '^g' ];
        elseif strcmp(lcode,'...---....')
            deco= [deco '^h' ];
        elseif strcmp(lcode,'...---..')
            deco= [deco '^i' ];
        elseif strcmp(lcode,'...---.---')
            deco= [deco '^j' ];
        elseif strcmp(lcode,'...----.-')
            deco= [deco '^k' ];
        elseif strcmp(lcode,'...---.-..')
            deco= [deco '^l' ];
        elseif strcmp(lcode,'...-----')
            deco= [deco '^m' ];
        elseif strcmp(lcode,'...----.')
            deco= [deco '^n' ];
        elseif strcmp(lcode,'...------')
            deco= [deco '^o' ];
        elseif strcmp(lcode,'...---.--.')
            deco= [deco '^p' ];
        elseif strcmp(lcode,'...-----.-')
            deco= [deco '^q' ];
        elseif strcmp(lcode,'...---.-.')
            deco= [deco '^r' ];
        elseif strcmp(lcode,'...---...')
            deco= [deco '^s' ];
        elseif strcmp(lcode,'...----')
            deco= [deco '^t' ];
        elseif strcmp(lcode,'...---..-')
            deco= [deco '^u' ];
        elseif strcmp(lcode,'...---...-')
            deco= [deco '^v' ];
        elseif strcmp(lcode,'...-..-.--')
            deco= [deco '^w' ];
        elseif strcmp(lcode,'...----..-')
            deco= [deco '^x' ];
        elseif strcmp(lcode,'...----.--')
            deco= [deco '^y' ];
        elseif strcmp(lcode,'...-----..')
            deco= [deco '^z' ];
        elseif strcmp(lcode,'...----.-.--')
            deco= [deco '^!' ];
        elseif strcmp(lcode,'...---.--.-.')
            deco= [deco '^@' ];
        elseif strcmp(lcode,'...--- ----.----')
            deco= [deco '^#' ];
        elseif strcmp(lcode,'...---...-..-')
            deco= [deco '^$' ];
        elseif strcmp(lcode,'...---...--..')
            deco= [deco '^%' ];
        elseif strcmp(lcode,'...---...---')
            deco= [deco '^^' ];
        elseif strcmp(lcode,'...---.-...')
            deco= [deco '^&' ];
        elseif strcmp(lcode,'...---...--..-')
            deco= [deco '^*' ];
        elseif strcmp(lcode,'...----.--.')
            deco= [deco '^(' ];
        elseif strcmp(lcode,'...-..- -.--.-')
            deco= [deco '^)' ];
        elseif strcmp(lcode,'...---..--.-')
            deco= [deco '^_' ];
        elseif strcmp(lcode,'...---.--.-.')
            deco= [deco '^+' ];
        elseif strcmp(lcode,'...---..-')
            deco= [deco '^=' ];
        elseif strcmp(lcode,'...------...')
            deco= [deco '^:' ];
        elseif strcmp(lcode,'...----.-.-.')
            deco= [deco '^;' ];
        elseif strcmp(lcode,'...---..--..')
            deco= [deco '^?' ];
        elseif strcmp(lcode,'...----..-.')
            deco= [deco '^/' ];
        elseif strcmp(lcode,'...----....-')
            deco= [deco '^\' ];
        elseif strcmp(lcode,'...----..-..-')
            deco= [deco '^|' ];
        elseif strcmp(lcode,'.-...')
            deco= [deco '&' ];
        elseif strcmp(lcode,'.-....-')
            deco= [deco '&a' ];
        elseif strcmp(lcode,'.-.....')
            deco= [deco '&b' ];
        elseif strcmp(lcode,'.-...-.-.')
            deco= [deco '&c' ];
        elseif strcmp(lcode,'.-...-..')
            deco= [deco '&d' ];
        elseif strcmp(lcode,'.-....')
            deco= [deco '&e' ];
        elseif strcmp(lcode,'.-.....-.')
            deco=[deco '&f' ];
        elseif strcmp(lcode,'.-...--.')
            deco= [deco '&g' ];
        elseif strcmp(lcode,'.-.......')
            deco= [deco '&h' ];
        elseif strcmp(lcode,'.-.....')
            deco= [deco '&i' ];
        elseif strcmp(lcode,'.-....---')
            deco= [deco '&j' ];
        elseif strcmp(lcode,'.-...-.-')
            deco= [deco '&k' ];
        elseif strcmp(lcode,'.-....-..')
            deco= [deco '&l' ];
        elseif strcmp(lcode,'.-...--')
            deco= [deco '&m' ];
        elseif strcmp(lcode,'.-...-.')
            deco= [deco '&n' ];
        elseif strcmp(lcode,'.-...---')
            deco= [deco '&o' ];
        elseif strcmp(lcode,'.-....--.')
            deco= [deco '&p' ];
        elseif strcmp(lcode,'.-...--.-')
            deco= [deco '&q' ];
        elseif strcmp(lcode,'.-....-.')
            deco= [deco '&r' ];
        elseif strcmp(lcode,'.-......')
            deco= [deco '&s' ];
        elseif strcmp(lcode,'.-...-')
            deco= [deco '&t' ];
        elseif strcmp(lcode,'.-.....-')
            deco= [deco '&u' ];
        elseif strcmp(lcode,'.-.....-')
            deco= [deco '&v' ];
        elseif strcmp(lcode,'.-....--')
            deco= [deco '&w' ];
        elseif strcmp(lcode,'.-...-..-')
            deco= [deco '&x' ];
        elseif strcmp(lcode,'.-...-.--')
            deco= [deco '&y' ];
        elseif strcmp(lcode,'..-...--..')
            deco= [deco '&z' ];
        elseif strcmp(lcode,'.-...-.-.--')
            deco= [deco '&!' ];
        elseif strcmp(lcode,'.-....--.-.')
            deco= [deco '&@' ];
        elseif strcmp(lcode,'.-...----.----')
            deco= [deco '&#' ];
        elseif strcmp(lcode,'.-......-..-')
            deco= [deco '&$' ];
        elseif strcmp(lcode,'.-......--..')
            deco= [deco '&%' ];
        elseif strcmp(lcode,'.-......---')
            deco= [deco '&^' ];
        elseif strcmp(lcode,'.-....-...')
            deco= [deco '&&' ];
        elseif strcmp(lcode,'.-......--..-')
            deco= [deco '&*' ];
        elseif strcmp(lcode,'.-...-.--.')
            deco= [deco '&(' ];
        elseif strcmp(lcode,'.-...-.--.-')
            deco= [deco '&)' ];
        elseif strcmp(lcode,'.-.....--.-')
            deco= [deco '&_' ];
        elseif strcmp(lcode,'.-....--.-.')
            deco= [deco '&+' ];
        elseif strcmp(lcode,'.-.....-')
            deco= [deco '&=' ];
        elseif strcmp(lcode,'.-...---...')
            deco= [deco '&:' ];
        elseif strcmp(lcode,'.-...-.-.-.')
            deco= [deco '&;' ];
        elseif strcmp(lcode,'.-.....--..')
            deco= [deco '&?' ];
        elseif strcmp(lcode,'.-...-..-.')
            deco= [deco '&/' ];
        elseif strcmp(lcode,'.-...-....-')
            deco= [deco '&\' ];
        elseif strcmp(lcode,'.-...-..-..-')
            deco= [deco '&|' ];
        elseif strcmp(lcode,'.-....----')
            deco= [deco '&1' ];
        elseif strcmp(lcode,'.-.....---')
            deco= [deco '&2' ];
        elseif strcmp(lcode,'.-......--')
            deco= [deco '&3' ];
        elseif strcmp(lcode,'.-.......-')
            deco= [deco '&4' ];
        elseif strcmp(lcode,'.-........')
            deco= [deco '&5' ];
        elseif strcmp(lcode,'.-...-....')
            deco= [deco '&6' ];
        elseif strcmp(lcode,'.-...--...')
            deco= [deco '&7' ];
        elseif strcmp(lcode,'.-...---..')
            deco= [deco '&8' ];
        elseif strcmp(lcode,'.-...----.')
            deco= [deco '&9' ];
        elseif strcmp(lcode,'.-...-----')
            deco= [deco '&0' ];
        elseif strcmp(lcode,'...--..-')
            deco= [deco '*' ];
        elseif strcmp(lcode,'...--..-.-')
            deco= [deco '*a' ];
        elseif strcmp(lcode,'...--..-..')
            deco= [deco '*b' ];
        elseif strcmp(lcode,'...--..--.-.')
            deco= [deco '*c' ];
        elseif strcmp(lcode,'...--..--..')
            deco= [deco '*d' ];
        elseif strcmp(lcode,'...--..-.')
            deco= [deco '*e' ];
        elseif strcmp(lcode,'...--..-..-.')
            deco=[deco '*f' ];
        elseif strcmp(lcode,'...--..---.')
            deco= [deco '*g' ];
        elseif strcmp(lcode,'...--..-....')
            deco= [deco '*h' ];
        elseif strcmp(lcode,'...--..-..')
            deco= [deco '*i' ];
        elseif strcmp(lcode,'...--..-.---')
            deco= [deco '*j' ];
        elseif strcmp(lcode,'...--..--.-')
            deco= [deco '*k' ];
        elseif strcmp(lcode,'...--..-.-..')
            deco= [deco '*l' ];
        elseif strcmp(lcode,'...--..---')
            deco= [deco '*m' ];
        elseif strcmp(lcode,'...--..--.')
            deco= [deco '*n' ];
        elseif strcmp(lcode,'...--..----')
            deco= [deco '*o' ];
        elseif strcmp(lcode,'...--..-.--.')
            deco= [deco '*p' ];
        elseif strcmp(lcode,'...--..---.-')
            deco= [deco '*q' ];
        elseif strcmp(lcode,'...--..-.-.')
            deco= [deco '*r' ];
        elseif strcmp(lcode,'...--..-...')
            deco= [deco '*s' ];
        elseif strcmp(lcode,'...--..--')
            deco= [deco '*t' ];
        elseif strcmp(lcode,'...--..-..-')
            deco= [deco '*u' ];
        elseif strcmp(lcode,'...--..-...-')
            deco= [deco '*v' ];
        elseif strcmp(lcode,'...--..-.--')
            deco= [deco '*w' ];
        elseif strcmp(lcode,'...--..--..-')
            deco= [deco '*x' ];
        elseif strcmp(lcode,'...--..--.--')
            deco= [deco '*y' ];
        elseif strcmp(lcode,'...--..---..')
            deco= [deco '*z' ];
        elseif strcmp(lcode,'...--..--.-.--')
            deco= [deco '*!' ];
        elseif strcmp(lcode,'...--..-.--.-.')
            deco= [deco '*@' ];
        elseif strcmp(lcode,'...--..-----.----')
            deco= [deco '*#' ];
        elseif strcmp(lcode,'...--..-...-..-')
            deco= [deco '*$' ];
        elseif strcmp(lcode,'...--..-...--..')
            deco= [deco '*%' ];
        elseif strcmp(lcode,'...--..-...---')
            deco= [deco '*^' ];
        elseif strcmp(lcode,'...--..-.-...')
            deco= [deco '*&' ];
        elseif strcmp(lcode,'...--..-...--..-')
            deco= [deco '**' ];
        elseif strcmp(lcode,'...--..--.--.')
            deco= [deco '*(' ];
        elseif strcmp(lcode,'...--..--.--.-')
            deco= [deco '*)' ];
        elseif strcmp(lcode,'...--..-..--.-')
            deco= [deco '*_' ];
        elseif strcmp(lcode,'...--..-.--.-.')
            deco= [deco '*+' ];
        elseif strcmp(lcode,'...--..-..-')
            deco= [deco '*=' ];
        elseif strcmp(lcode,'...--..----...')
            deco= [deco '*:' ];
        elseif strcmp(lcode,'...--..--.-.-.')
            deco= [deco '*;' ];
        elseif strcmp(lcode,'...--..-..--..')
            deco= [deco '*?' ];
        elseif strcmp(lcode,'...--..--..-.')
            deco= [deco '*/' ];
        elseif strcmp(lcode,'...--..--....-')
            deco= [deco '*\' ];
        elseif strcmp(lcode,'...--..--..-..-')
            deco= [deco '*|' ];
        elseif strcmp(lcode,'...--..-.----')
            deco= [deco '*1' ];
        elseif strcmp(lcode,'...--..-..---')
            deco= [deco '*2' ];
        elseif strcmp(lcode,'...--..-...--')
            deco= [deco '*3' ];
        elseif strcmp(lcode,'...--..-....-')
            deco= [deco '*4' ];
        elseif strcmp(lcode,'...--..-.....')
            deco= [deco '*5' ];
        elseif strcmp(lcode,'...--..--....')
            deco= [deco '*6' ];
        elseif strcmp(lcode,'...--..---...')
            deco= [deco '*7' ];
        elseif strcmp(lcode,'...--..----..')
            deco= [deco '*8' ];
        elseif strcmp(lcode,'...--..-----.')
            deco= [deco '*9' ];
        elseif strcmp(lcode,'...--..------')
            deco= [deco '*0' ];
        elseif strcmp(lcode,'-.--.')
            deco= [deco '(' ];
        elseif strcmp(lcode,'-.--..-')
            deco= [deco '(a' ];
        elseif strcmp(lcode,'-.--...')
            deco= [deco '(b' ];
        elseif strcmp(lcode,'-.--.-.-.')
            deco= [deco '(c' ];
        elseif strcmp(lcode,'-.--.-..')
            deco= [deco '(d' ];
        elseif strcmp(lcode,'-.--..')
            deco= [deco '(e' ];
        elseif strcmp(lcode,'-.--...-.')
            deco=[deco '(f' ];
        elseif strcmp(lcode,'-.--.--.')
            deco= [deco '(g' ];
        elseif strcmp(lcode,'-.--.....')
            deco= [deco '(h' ];
        elseif strcmp(lcode,'-.--...')
            deco= [deco '(i' ];
        elseif strcmp(lcode,'-.--..---')
            deco= [deco '(j' ];
        elseif strcmp(lcode,'-.--.-.-')
            deco= [deco '(k' ];
        elseif strcmp(lcode,'-.--..-..')
            deco= [deco '(l' ];
        elseif strcmp(lcode,'-.--.--')
            deco= [deco '(m' ];
        elseif strcmp(lcode,'-.--.-.')
            deco= [deco '(n' ];
        elseif strcmp(lcode,'-.--.---')
            deco= [deco '(o' ];
        elseif strcmp(lcode,'-.--..--.')
            deco= [deco '(p' ];
        elseif strcmp(lcode,'-.--.--.-')
            deco= [deco '(q' ];
        elseif strcmp(lcode,'-.--..-.')
            deco= [deco '(r' ];
        elseif strcmp(lcode,'-.--....')
            deco= [deco '(s' ];
        elseif strcmp(lcode,'-.--.-')
            deco= [deco '(t' ];
        elseif strcmp(lcode,'-.--...-')
            deco= [deco '(u' ];
        elseif strcmp(lcode,'-.--....-')
            deco= [deco '(v' ];
        elseif strcmp(lcode,'-.--..--')
            deco= [deco '(w' ];
        elseif strcmp(lcode,'-.--.-..-')
            deco= [deco '(x' ];
        elseif strcmp(lcode,'-.--.-.--')
            deco= [deco '(y' ];
        elseif strcmp(lcode,'-.--.--..')
            deco= [deco '(z' ];
        elseif strcmp(lcode,'-.--.-.-.--')
            deco= [deco '(!' ];
        elseif strcmp(lcode,'-.--..--.-.')
            deco= [deco '(@' ];
        elseif strcmp(lcode,'-.--.----.----')
            deco= [deco '(#' ];
        elseif strcmp(lcode,'-.--....-..-')
            deco= [deco '($' ];
        elseif strcmp(lcode,'-.--....--..')
            deco= [deco '(%' ];
        elseif strcmp(lcode,'-.--....---')
            deco= [deco '(^' ];
        elseif strcmp(lcode,'-.--..-...')
            deco= [deco '(&' ];
        elseif strcmp(lcode,'-.--....--..-')
            deco= [deco '(*' ];
        elseif strcmp(lcode,'-.--.-.--.')
            deco= [deco '((' ];
        elseif strcmp(lcode,'-.--.-.--.-')
            deco= [deco '()' ];
        elseif strcmp(lcode,'-.--...--.-')
            deco= [deco '(_' ];
        elseif strcmp(lcode,'-.--..--.-.')
            deco= [deco '(+' ];
        elseif strcmp(lcode,'-.--...-')
            deco= [deco '(=' ];
        elseif strcmp(lcode,'-.--.---...')
            deco= [deco '(:' ];
        elseif strcmp(lcode,'-.--.-.-.-.')
            deco= [deco '(;' ];
        elseif strcmp(lcode,'-.--...--..')
            deco= [deco '(?' ];
        elseif strcmp(lcode,'-.--.-..-.')
            deco= [deco '(/' ];
        elseif strcmp(lcode,'-.--.-....-')
            deco= [deco '(\' ];
        elseif strcmp(lcode,'-.--.-..-..-')
            deco= [deco '(|' ];
        elseif strcmp(lcode,'-.--..----')
            deco= [deco '(1' ];
        elseif strcmp(lcode,'-.--...---')
            deco= [deco '(2' ];
        elseif strcmp(lcode,'-.--....--')
            deco= [deco '(3' ];
        elseif strcmp(lcode,'-.--.....-')
            deco= [deco '(4' ];
        elseif strcmp(lcode,'-.--......')
            deco= [deco '(5' ];
        elseif strcmp(lcode,'-.--.-....')
            deco= [deco '(6' ];
        elseif strcmp(lcode,'-.--.--...')
            deco= [deco '(7' ];
        elseif strcmp(lcode,'-.--.---..')
            deco= [deco '(8' ];
        elseif strcmp(lcode,'-.--.----.')
            deco= [deco '(9' ];
        elseif strcmp(lcode,'-.--.-----')
            deco= [deco '(0' ];
        elseif strcmp(lcode,'-.--.-')
            deco= [deco ')' ];
        elseif strcmp(lcode,'-.--.-.-')
            deco= [deco ')a' ];
        elseif strcmp(lcode,'-.--.-..')
            deco= [deco ')b' ];
        elseif strcmp(lcode,'-.--.--.-.')
            deco= [deco ')c' ];
        elseif strcmp(lcode,'-.--.--..')
            deco= [deco ')d' ];
        elseif strcmp(lcode,'-.--.-.')
            deco= [deco ')e' ];
        elseif strcmp(lcode,'-.--.-..-.')
            deco=[deco ')f' ];
        elseif strcmp(lcode,'-.--.---.')
            deco= [deco ')g' ];
        elseif strcmp(lcode,'-.--.-....')
            deco= [deco ')h' ];
        elseif strcmp(lcode,'-.--.-..')
            deco= [deco ')i' ];
        elseif strcmp(lcode,'-.--.-.---')
            deco= [deco ')j' ];
        elseif strcmp(lcode,'-.--.--.-')
            deco= [deco ')k' ];
        elseif strcmp(lcode,'-.--.-.-..')
            deco= [deco ')l' ];
        elseif strcmp(lcode,'-.--.---')
            deco= [deco ')m' ];
        elseif strcmp(lcode,'-.--.--.')
            deco= [deco ')n' ];
        elseif strcmp(lcode,'-.--.----')
            deco= [deco ')o' ];
        elseif strcmp(lcode,'-.--.-.--.')
            deco= [deco ')p' ];
        elseif strcmp(lcode,'-.--.---.-')
            deco= [deco ')q' ];
        elseif strcmp(lcode,'-.--.-.-.')
            deco= [deco ')r' ];
        elseif strcmp(lcode,'-.--.-...')
            deco= [deco ')s' ];
        elseif strcmp(lcode,'-.--.--')
            deco= [deco ')t' ];
        elseif strcmp(lcode,'-.--.-..-')
            deco= [deco ')u' ];
        elseif strcmp(lcode,'-.--.-...-')
            deco= [deco ')v' ];
        elseif strcmp(lcode,'-.--.-.--')
            deco= [deco ')w' ];
        elseif strcmp(lcode,'-.--.--..-')
            deco= [deco ')x' ];
        elseif strcmp(lcode,'-.--.--.--')
            deco= [deco ')y' ];
        elseif strcmp(lcode,'-.--.---..')
            deco= [deco ')z' ];
        elseif strcmp(lcode,'-.--.--.-.--')
            deco= [deco ')!' ];
        elseif strcmp(lcode,'-.--.-.--.-.')
            deco= [deco ')@' ];
        elseif strcmp(lcode,'-.--.-----.----')
            deco= [deco ')#' ];
        elseif strcmp(lcode,'-.--.-...-..-')
            deco= [deco ')$' ];
        elseif strcmp(lcode,'-.--.-...--..')
            deco= [deco ')%' ];
        elseif strcmp(lcode,'-.--.-...---')
            deco= [deco ')^' ];
        elseif strcmp(lcode,'-.--.-.-...')
            deco= [deco ')&' ];
        elseif strcmp(lcode,'-.--.-...--..-')
            deco= [deco ')*' ];
        elseif strcmp(lcode,'-.--.--.--.')
            deco= [deco ')(' ];
        elseif strcmp(lcode,'-.--.--.--.-')
            deco= [deco '))' ];
        elseif strcmp(lcode,'-.--.-..--.-')
            deco= [deco ')_' ];
        elseif strcmp(lcode,'-.--.-.--.-.')
            deco= [deco ')+' ];
        elseif strcmp(lcode,'-.--.-..-')
            deco= [deco ')=' ];
        elseif strcmp(lcode,'-.--.----...')
            deco= [deco '):' ];
        elseif strcmp(lcode,'-.--.--.-.-.')
            deco= [deco ');' ];
        elseif strcmp(lcode,'-.--.-..--..')
            deco= [deco ')?' ];
        elseif strcmp(lcode,'-.--.--..-.')
            deco= [deco ')/' ];
        elseif strcmp(lcode,'-.--.--....-')
            deco= [deco ')\' ];
        elseif strcmp(lcode,'-.--.--..-..-')
            deco= [deco ')|' ];
        elseif strcmp(lcode,'-.--.-.----')
            deco= [deco ')1' ];
        elseif strcmp(lcode,'-.--.-..---')
            deco= [deco ')2' ];
        elseif strcmp(lcode,'-.--.-...--')
            deco= [deco ')3' ];
        elseif strcmp(lcode,'-.--.-....-')
            deco= [deco ')4' ];
        elseif strcmp(lcode,'-.--.-.....')
            deco= [deco ')5' ];
        elseif strcmp(lcode,'-.--.--....')
            deco= [deco ')6' ];
        elseif strcmp(lcode,'-.--.---...')
            deco= [deco ')7' ];
        elseif strcmp(lcode,'-.--.----..')
            deco= [deco ')8' ];
        elseif strcmp(lcode,'-.--.-----.')
            deco= [deco ')9' ];
        elseif strcmp(lcode,'-.--.------')
            deco= [deco ')0' ];
        elseif strcmp(lcode,'..--.-')
            deco= [deco '_' ];
        elseif strcmp(lcode,'..--.-.-')
            deco= [deco '_a' ];
        elseif strcmp(lcode,'..--.-..')
            deco= [deco '_b' ];
        elseif strcmp(lcode,'..--.--.-.')
            deco= [deco '_c' ];
        elseif strcmp(lcode,'..--.--..')
            deco= [deco '_d' ];
        elseif strcmp(lcode,'..--.-.')
            deco= [deco '_e' ];
        elseif strcmp(lcode,'..--.-..-.')
            deco=[deco '_f' ];
        elseif strcmp(lcode,'..--.---.')
            deco= [deco '_g' ];
        elseif strcmp(lcode,'..--.-....')
            deco= [deco '_h' ];
        elseif strcmp(lcode,'..--.-..')
            deco= [deco '_i' ];
        elseif strcmp(lcode,'..--.-.---')
            deco= [deco '_j' ];
        elseif strcmp(lcode,'..--.--.-')
            deco= [deco '_k' ];
        elseif strcmp(lcode,'v..--.-.-..')
            deco= [deco '_l' ];
        elseif strcmp(lcode,'..--.---')
            deco= [deco '_m' ];
        elseif strcmp(lcode,'..--.--.')
            deco= [deco '_n' ];
        elseif strcmp(lcode,'..--.----')
            deco= [deco '_o' ];
        elseif strcmp(lcode,'..--.-.--.')
            deco= [deco '_p' ];
        elseif strcmp(lcode,'..--.---.-')
            deco= [deco '_q' ];
        elseif strcmp(lcode,'..--.-.-.')
            deco= [deco '_r' ];
        elseif strcmp(lcode,'..--.-...')
            deco= [deco '_s' ];
        elseif strcmp(lcode,'..--.--')
            deco= [deco '_t' ];
        elseif strcmp(lcode,'..--.-..-')
            deco= [deco '_u' ];
        elseif strcmp(lcode,'..--.-...-')
            deco= [deco '_v' ];
        elseif strcmp(lcode,'...--.-.--')
            deco= [deco '_w' ];
        elseif strcmp(lcode,'..--.--..-')
            deco= [deco '_x' ];
        elseif strcmp(lcode,'..--.--.--')
            deco= [deco '_y' ];
        elseif strcmp(lcode,'..--.---..')
            deco= [deco '_z' ];
        elseif strcmp(lcode,'..--.--.-.--')
            deco= [deco '_!' ];
        elseif strcmp(lcode,'..--.-.--.-.')
            deco= [deco '_@' ];
        elseif strcmp(lcode,'..--.-----.----')
            deco= [deco '_#' ];
        elseif strcmp(lcode,'..--.-...-..-')
            deco= [deco '_$' ];
        elseif strcmp(lcode,'..--.-...--..')
            deco= [deco '_%' ];
        elseif strcmp(lcode,'..--.-...---')
            deco= [deco '_^' ];
        elseif strcmp(lcode,'..--.-.-...')
            deco= [deco '_&' ];
        elseif strcmp(lcode,'..--.-...--..-')
            deco= [deco '_*' ];
        elseif strcmp(lcode,'..--.--.--.')
            deco= [deco '_(' ];
        elseif strcmp(lcode,'..--.--.--.-')
            deco= [deco '_)' ];
        elseif strcmp(lcode,'..--.-..--.-')
            deco= [deco '__' ];
        elseif strcmp(lcode,'..--.-.--.-.')
            deco= [deco '_+' ];
        elseif strcmp(lcode,'..--.-..-')
            deco= [deco '_=' ];
        elseif strcmp(lcode,'..--.----...')
            deco= [deco '_:' ];
        elseif strcmp(lcode,'..--.--.-.-.')
            deco= [deco '_;' ];
        elseif strcmp(lcode,'..--.-..--..')
            deco= [deco '_?' ];
        elseif strcmp(lcode,'..--.--..-.')
            deco= [deco '_/' ];
        elseif strcmp(lcode,'..--.--....-')
            deco= [deco '_\' ];
        elseif strcmp(lcode,'..--.--..-..-')
            deco= [deco '_|' ];
        elseif strcmp(lcode,'..--.-.----')
            deco= [deco '_1' ];
        elseif strcmp(lcode,'..--.-..---')
            deco= [deco '_2' ];
        elseif strcmp(lcode,'..--.-...--')
            deco= [deco '_3' ];
        elseif strcmp(lcode,'..--.-....-')
            deco= [deco '_4' ];
        elseif strcmp(lcode,'..--.-.....')
            deco= [deco '_5' ];
        elseif strcmp(lcode,'..--.--....')
            deco= [deco '_6' ];
        elseif strcmp(lcode,'..--.---...')
            deco= [deco '_7' ];
        elseif strcmp(lcode,'..--.----..')
            deco= [deco '_8' ];
        elseif strcmp(lcode,'..--.-----.')
            deco= [deco '_9' ];
        elseif strcmp(lcode,'..--.------')
            deco= [deco '_0' ];
        elseif strcmp(lcode,'+')
            deco= [deco '.--.-.' ];
        elseif strcmp(lcode,'.--.-..-')
            deco= [deco '+a' ];
        elseif strcmp(lcode,'.--.-...')
            deco= [deco '+b' ];
        elseif strcmp(lcode,'.--.-.-.-.')
            deco= [deco '+c' ];
        elseif strcmp(lcode,'.--.-.-..')
            deco= [deco '+d' ];
        elseif strcmp(lcode,'.--.-..')
            deco= [deco '+e' ];
        elseif strcmp(lcode,'.--.-...-.')
            deco=[deco '+f' ];
        elseif strcmp(lcode,'.--.-.--.')
            deco= [deco '+g' ];
        elseif strcmp(lcode,'.--.-.....')
            deco= [deco '+h' ];
        elseif strcmp(lcode,'.--.-...')
            deco= [deco '+i' ];
        elseif strcmp(lcode,'.--.-..---')
            deco= [deco '+j' ];
        elseif strcmp(lcode,'.--.-.-.-')
            deco= [deco '+k' ];
        elseif strcmp(lcode,'.--.-..-..')
            deco= [deco '+l' ];
        elseif strcmp(lcode,'.--.-.--')
            deco= [deco '+m' ];
        elseif strcmp(lcode,'.--.-.-.')
            deco= [deco '+n' ];
        elseif strcmp(lcode,'.--.-.---')
            deco= [deco '+o' ];
        elseif strcmp(lcode,'.--.-..--.')
            deco= [deco '+p' ];
        elseif strcmp(lcode,'.--.-.--.-')
            deco= [deco '+q' ];
        elseif strcmp(lcode,'.--.-..-.')
            deco= [deco '+r' ];
        elseif strcmp(lcode,'.--.-....')
            deco= [deco '+s' ];
        elseif strcmp(lcode,'.--.-.-')
            deco= [deco '+t' ];
        elseif strcmp(lcode,'.--.-...-')
            deco= [deco '+u' ];
        elseif strcmp(lcode,'.--.-....-')
            deco= [deco '+v' ];
        elseif strcmp(lcode,'.--.-..--')
            deco= [deco '+w' ];
        elseif strcmp(lcode,'.--.-.-..-')
            deco= [deco '+x' ];
        elseif strcmp(lcode,'.--.-.-.--')
            deco= [deco '+y' ];
        elseif strcmp(lcode,'.--.-.--..')
            deco= [deco '+z' ];
        elseif strcmp(lcode,'.--.-.-.-.--')
            deco= [deco '+!' ];
        elseif strcmp(lcode,'.--.-..--.-.')
            deco= [deco '+@' ];
        elseif strcmp(lcode,'.--.-.----.----')
            deco= [deco '+#' ];
        elseif strcmp(lcode,'.--.-....-..-')
            deco= [deco '+$' ];
        elseif strcmp(lcode,'.--.-....--..')
            deco= [deco '+%' ];
        elseif strcmp(lcode,'.--.-....---')
            deco= [deco '+^' ];
        elseif strcmp(lcode,'.--.-..-...')
            deco= [deco '+&' ];
        elseif strcmp(lcode,'.--.-....--..-')
            deco= [deco '+*' ];
        elseif strcmp(lcode,'.--.-.-.--.')
            deco= [deco '+(' ];
        elseif strcmp(lcode,'.--.-.-.--.-')
            deco= [deco '+)' ];
        elseif strcmp(lcode,'.--.-...--.-')
            deco= [deco '+_' ];
        elseif strcmp(lcode,'.--.-..--.-.')
            deco= [deco '++' ];
        elseif strcmp(lcode,'.--.-...-')
            deco= [deco '+=' ];
        elseif strcmp(lcode,'.--.-.---...')
            deco= [deco '+:' ];
        elseif strcmp(lcode,'.--.-.-.-.-.')
            deco= [deco '+;' ];
        elseif strcmp(lcode,'.--.-...--..')
            deco= [deco '+?' ];
        elseif strcmp(lcode,'.--.-.-..-.')
            deco= [deco '+/' ];
        elseif strcmp(lcode,'.--.-.-....-')
            deco= [deco '+\' ];
        elseif strcmp(lcode,'.--.-.-..-..-')
            deco= [deco '+|' ];
        elseif strcmp(lcode,'.--.-..----')
            deco= [deco '+1' ];
        elseif strcmp(lcode,'.--.-...---')
            deco= [deco '+2' ];
        elseif strcmp(lcode,'.--.-....--')
            deco= [deco '+3' ];
        elseif strcmp(lcode,'.--.-.....-')
            deco= [deco '+4' ];
        elseif strcmp(lcode,'.--.-......')
            deco= [deco '+5' ];
        elseif strcmp(lcode,'.--.-.-....')
            deco= [deco '+6' ];
        elseif strcmp(lcode,'.--.-.--...')
            deco= [deco '+7' ];
        elseif strcmp(lcode,'.--.-.---..')
            deco= [deco '+8' ];
        elseif strcmp(lcode,'.--.-.----.')
            deco= [deco '+9' ];
        elseif strcmp(lcode,'.--.-.-----')
            deco= [deco '+0' ];
        elseif strcmp(lcode,'-...-')
            deco= [deco '=' ];
        elseif strcmp(lcode,'-...-.-')
            deco= [deco '=a' ];
        elseif strcmp(lcode,'-...-..')
            deco= [deco '=b' ];
        elseif strcmp(lcode,'-...--.-.')
            deco= [deco '=c' ];
        elseif strcmp(lcode,'-...--..')
            deco= [deco '=d' ];
        elseif strcmp(lcode,'-...-.')
            deco= [deco '=e' ];
        elseif strcmp(lcode,'-...-..-.')
            deco=[deco '=f' ];
        elseif strcmp(lcode,'-...---.')
            deco= [deco '=g' ];
        elseif strcmp(lcode,'-...-....')
            deco= [deco '=h' ];
        elseif strcmp(lcode,'-...-..')
            deco= [deco '=i' ];
        elseif strcmp(lcode,'-...-.---')
            deco= [deco '=j' ];
        elseif strcmp(lcode,'-...--.-')
            deco= [deco '=k' ];
        elseif strcmp(lcode,'-...-.-..')
            deco= [deco '=l' ];
        elseif strcmp(lcode,'-...---')
            deco= [deco '=m' ];
        elseif strcmp(lcode,'-...--.')
            deco= [deco '=n' ];
        elseif strcmp(lcode,'-...----')
            deco= [deco '=o' ];
        elseif strcmp(lcode,'-...-.--.')
            deco= [deco '=p' ];
        elseif strcmp(lcode,'-...---.-')
            deco= [deco '=q' ];
        elseif strcmp(lcode,'-...-.-.')
            deco= [deco '=r' ];
        elseif strcmp(lcode,'-...-...')
            deco= [deco '=s' ];
        elseif strcmp(lcode,'-...--')
            deco= [deco '=t' ];
        elseif strcmp(lcode,'-...-..-')
            deco= [deco '=u' ];
        elseif strcmp(lcode,'-...-...-')
            deco= [deco '=v' ];
        elseif strcmp(lcode,'-...-.--')
            deco= [deco '=w' ];
        elseif strcmp(lcode,'-...--..-')
            deco= [deco '=x' ];
        elseif strcmp(lcode,'-...--.--')
            deco= [deco '=y' ];
        elseif strcmp(lcode,'-...---..')
            deco= [deco '=z' ];
        elseif strcmp(lcode,'-...--.-.--')
            deco= [deco '=!' ];
        elseif strcmp(lcode,'-...-.--.-.')
            deco= [deco '=@' ];
        elseif strcmp(lcode,'-...-----.----')
            deco= [deco '=#' ];
        elseif strcmp(lcode,'-...-...-..-')
            deco= [deco '=$' ];
        elseif strcmp(lcode,'-...-...--..')
            deco= [deco '=%' ];
        elseif strcmp(lcode,'-...-...---')
            deco= [deco '=^' ];
        elseif strcmp(lcode,'-...-.-...')
            deco= [deco '=&' ];
        elseif strcmp(lcode,'-...-...--..-')
            deco= [deco '=*' ];
        elseif strcmp(lcode,'-...--.--.')
            deco= [deco '=(' ];
        elseif strcmp(lcode,'-...--.--.-')
            deco= [deco '=)' ];
        elseif strcmp(lcode,'-...-..--.-')
            deco= [deco '=_' ];
        elseif strcmp(lcode,'-...-.--.-.')
            deco= [deco '=+' ];
        elseif strcmp(lcode,'-...-..-')
            deco= [deco '==' ];
        elseif strcmp(lcode,'-...----...')
            deco= [deco '=:' ];
        elseif strcmp(lcode,'-...--.-.-.')
            deco= [deco '=;' ];
        elseif strcmp(lcode,'-...-..--..')
            deco= [deco '=?' ];
        elseif strcmp(lcode,'-...--..-.')
            deco= [deco '=/' ];
        elseif strcmp(lcode,'-...--....-')
            deco= [deco '=\' ];
        elseif strcmp(lcode,'-...--..-..-')
            deco= [deco '=|' ];
        elseif strcmp(lcode,'-...-.----')
            deco= [deco '=1' ];
        elseif strcmp(lcode,'-...-..---')
            deco= [deco '=2' ];
        elseif strcmp(lcode,'-...-...--')
            deco= [deco '=3' ];
        elseif strcmp(lcode,'-...-....-')
            deco= [deco '=4' ];
        elseif strcmp(lcode,'-...-.....')
            deco= [deco '=5' ];
        elseif strcmp(lcode,'-...--....')
            deco= [deco '=6' ];
        elseif strcmp(lcode,'-...---...')
            deco= [deco '=7' ];
        elseif strcmp(lcode,'-...----..')
            deco= [deco '=8' ];
        elseif strcmp(lcode,'-...-----.')
            deco= [deco '=9' ];
        elseif strcmp(lcode,'-...------')
            deco= [deco '=0' ];
        elseif strcmp(lcode,'---...')
            deco= [deco ':' ];
        elseif strcmp(lcode,'---....-')
            deco= [deco ':a' ];
        elseif strcmp(lcode,'---.....')
            deco= [deco ':b' ];
        elseif strcmp(lcode,'---...-.-.')
            deco= [deco ':c' ];
        elseif strcmp(lcode,'---...-..')
            deco= [deco ':d' ];
        elseif strcmp(lcode,'---....')
            deco= [deco ':e' ];
        elseif strcmp(lcode,'---.....-.')
            deco=[deco ':f' ];
        elseif strcmp(lcode,'---...--.')
            deco= [deco ':g' ];
        elseif strcmp(lcode,'---.......')
            deco= [deco ':h' ];
        elseif strcmp(lcode,'---.....')
            deco= [deco ':i' ];
        elseif strcmp(lcode,'---....---')
            deco= [deco ':j' ];
        elseif strcmp(lcode,'---...-.-')
            deco= [deco ':k' ];
        elseif strcmp(lcode,'---....-..')
            deco= [deco ':l' ];
        elseif strcmp(lcode,'---...--')
            deco= [deco ':m' ];
        elseif strcmp(lcode,'---...-.')
            deco= [deco ':n' ];
        elseif strcmp(lcode,'---...---')
            deco= [deco ':o' ];
        elseif strcmp(lcode,'---....--.')
            deco= [deco ':p' ];
        elseif strcmp(lcode,'---...--.-')
            deco= [deco ':q' ];
        elseif strcmp(lcode,'---....-.')
            deco= [deco ':r' ];
        elseif strcmp(lcode,'---......')
            deco= [deco ':s' ];
        elseif strcmp(lcode,'---...-')
            deco= [deco ':t' ];
        elseif strcmp(lcode,'---.....-')
            deco= [deco ':u' ];
        elseif strcmp(lcode,'---......-')
            deco= [deco ':v' ];
        elseif strcmp(lcode,'---....--')
            deco= [deco ':w' ];
        elseif strcmp(lcode,'---...-..-')
            deco= [deco ':x' ];
        elseif strcmp(lcode,'---...-.--')
            deco= [deco ':y' ];
        elseif strcmp(lcode,'---...--..')
            deco= [deco ':z' ];
        elseif strcmp(lcode,'---...-.-.--')
            deco= [deco ':!' ];
        elseif strcmp(lcode,'---....--.-.')
            deco= [deco ':@' ];
        elseif strcmp(lcode,'---...----.----')
            deco= [deco ':#' ];
        elseif strcmp(lcode,'---......-..-')
            deco= [deco ':$' ];
        elseif strcmp(lcode,'---......--..')
            deco= [deco ':%' ];
        elseif strcmp(lcode,'---......---')
            deco= [deco ':^' ];
        elseif strcmp(lcode,'---....-...')
            deco= [deco ':&' ];
        elseif strcmp(lcode,'---......--..-')
            deco= [deco ':*' ];
        elseif strcmp(lcode,'---...-.--.')
            deco= [deco ':(' ];
        elseif strcmp(lcode,'---...-.--.-')
            deco= [deco ':)' ];
        elseif strcmp(lcode,'---.....--.-')
            deco= [deco ':_' ];
        elseif strcmp(lcode,'---....--.-.')
            deco= [deco ':+' ];
        elseif strcmp(lcode,'---.....-')
            deco= [deco ':=' ];
        elseif strcmp(lcode,'---...---...')
            deco= [deco '::' ];
        elseif strcmp(lcode,'---...-.-.-.')
            deco= [deco ':;' ];
        elseif strcmp(lcode,'---.....--..')
            deco= [deco ':?' ];
        elseif strcmp(lcode,'---...-..-.')
            deco= [deco ':/' ];
        elseif strcmp(lcode,'---...-....-')
            deco= [deco ':\' ];
        elseif strcmp(lcode,'---...-..-..-')
            deco= [deco ':|' ];
        elseif strcmp(lcode,'---....----')
            deco= [deco ':1' ];
        elseif strcmp(lcode,'---.....---')
            deco= [deco ':2' ];
        elseif strcmp(lcode,'---......--')
            deco= [deco ':3' ];
        elseif strcmp(lcode,'---.......-')
            deco= [deco ':4' ];
        elseif strcmp(lcode,'---........')
            deco= [deco ':5' ];
        elseif strcmp(lcode,'---...-....')
            deco= [deco ':6' ];
        elseif strcmp(lcode,'...-..- --...')
            deco= [deco ':7' ];
        elseif strcmp(lcode,'---...---..')
            deco= [deco ':8' ];
        elseif strcmp(lcode,'---...----.')
            deco= [deco ':9' ];
        elseif strcmp(lcode,'---...-----')
            deco= [deco ':0' ];
        elseif strcmp(lcode,'-.-.-.')
            deco= [deco ';' ];
        elseif strcmp(lcode,'-.-.-..-')
            deco= [deco ';a' ];
        elseif strcmp(lcode,'-.-.-...')
            deco= [deco ';b' ];
        elseif strcmp(lcode,'-.-.-.-.-.')
            deco= [deco ';c' ];
        elseif strcmp(lcode,'-.-.-.-..')
            deco= [deco ';d' ];
        elseif strcmp(lcode,'-.-.-..')
            deco= [deco ';e' ];
        elseif strcmp(lcode,'-.-.-...-.')
            deco=[deco ';f' ];
        elseif strcmp(lcode,'-.-.-.--.')
            deco= [deco ';g' ];
        elseif strcmp(lcode,'-.-.-.....')
            deco= [deco ';h' ];
        elseif strcmp(lcode,'-.-.-...')
            deco= [deco ';i' ];
        elseif strcmp(lcode,'-.-.-..---')
            deco= [deco ';j' ];
        elseif strcmp(lcode,'-.-.-.-.-')
            deco= [deco ';k' ];
        elseif strcmp(lcode,'-.-.-..-..')
            deco= [deco ';l' ];
        elseif strcmp(lcode,'-.-.-.--')
            deco= [deco ';m' ];
        elseif strcmp(lcode,'-.-.-.-.')
            deco= [deco ';n' ];
        elseif strcmp(lcode,'-.-.-.---')
            deco= [deco ';o' ];
        elseif strcmp(lcode,'-.-.-..--.')
            deco= [deco ';p' ];
        elseif strcmp(lcode,'-.-.-.--.-')
            deco= [deco ';q' ];
        elseif strcmp(lcode,'-.-.-..-.')
            deco= [deco ';r' ];
        elseif strcmp(lcode,'-.-.-....')
            deco= [deco ';s' ];
        elseif strcmp(lcode,'-.-.-.-')
            deco= [deco ';t' ];
        elseif strcmp(lcode,'-.-.-...-')
            deco= [deco ';u' ];
        elseif strcmp(lcode,'-.-.-....-')
            deco= [deco ';v' ];
        elseif strcmp(lcode,'-.-.-..--')
            deco= [deco ';w' ];
        elseif strcmp(lcode,'-.-.-.-..-')
            deco= [deco ';x' ];
        elseif strcmp(lcode,'-.-.-.-.--')
            deco= [deco ';y' ];
        elseif strcmp(lcode,'-.-.-.--..')
            deco= [deco ';z' ];
        elseif strcmp(lcode,'-.-.-.-.-.--')
            deco= [deco ';!' ];
        elseif strcmp(lcode,'-.-.-..--.-.')
            deco= [deco ';@' ];
        elseif strcmp(lcode,'-.-.-.----.----')
            deco= [deco ';#' ];
        elseif strcmp(lcode,'-.-.-....-..-')
            deco= [deco ';$' ];
        elseif strcmp(lcode,'-.-.-....--..')
            deco= [deco ';%' ];
        elseif strcmp(lcode,'-.-.-....---')
            deco= [deco ';^' ];
        elseif strcmp(lcode,'-.-.-..-...')
            deco= [deco ';&' ];
        elseif strcmp(lcode,'-.-.-....--..-')
            deco= [deco ';*' ];
        elseif strcmp(lcode,'-.-.-.-.--.')
            deco= [deco ';(' ];
        elseif strcmp(lcode,'-.-.-.-.--.-')
            deco= [deco ';)' ];
        elseif strcmp(lcode,'-.-.-...--.-')
            deco= [deco ';_' ];
        elseif strcmp(lcode,'-.-.-..--.-.')
            deco= [deco ';+' ];
        elseif strcmp(lcode,'-.-.-...-')
            deco= [deco ';=' ];
        elseif strcmp(lcode,'-.-.-.---...')
            deco= [deco ';:' ];
        elseif strcmp(lcode,'-.-.-.-.-.-.')
            deco= [deco ';;' ];
        elseif strcmp(lcode,'-.-.-...--..')
            deco= [deco ';?' ];
        elseif strcmp(lcode,'-.-.-.-..-.')
            deco= [deco ';/' ];
        elseif strcmp(lcode,'-.-.-.-....-')
            deco= [deco ';\' ];
        elseif strcmp(lcode,'-.-.-.-..-..-')
            deco= [deco ';|' ];
        elseif strcmp(lcode,'-.-.-..----')
            deco= [deco ';1' ];
        elseif strcmp(lcode,'-.-.-...---')
            deco= [deco ';2' ];
        elseif strcmp(lcode,'-.-.-....--')
            deco= [deco ';3' ];
        elseif strcmp(lcode,'-.-.-.....-')
            deco= [deco ';4' ];
        elseif strcmp(lcode,'-.-.-......')
            deco= [deco ';5' ];
        elseif strcmp(lcode,'-.-.-.-....')
            deco= [deco ';6' ];
        elseif strcmp(lcode,'-.-.-.--...')
            deco= [deco ';7' ];
        elseif strcmp(lcode,'-.-.-.---..')
            deco= [deco ';8' ];
        elseif strcmp(lcode,'-.-.-.----.')
            deco= [deco ';9' ];
        elseif strcmp(lcode,'-.-.-.-----')
            deco= [deco ';0' ];
        elseif strcmp(lcode,'..--..')
            deco= [deco '?' ];
        elseif strcmp(lcode,'..--...-')
            deco= [deco '?a' ];
        elseif strcmp(lcode,'..--....')
            deco= [deco '?b' ];
        elseif strcmp(lcode,'..--..-.-.')
            deco= [deco '?c' ];
        elseif strcmp(lcode,'..--..-..')
            deco= [deco '?d' ];
        elseif strcmp(lcode,'..--...')
            deco= [deco '?e' ];
        elseif strcmp(lcode,'..--....-.')
            deco=[deco '?f' ];
        elseif strcmp(lcode,'..--..--.')
            deco= [deco '?g' ];
        elseif strcmp(lcode,'..--......')
            deco= [deco '?h' ];
        elseif strcmp(lcode,'..--....')
            deco= [deco '?i' ];
        elseif strcmp(lcode,'..--...---')
            deco= [deco '?j' ];
        elseif strcmp(lcode,'..--..-.-')
            deco= [deco '?k' ];
        elseif strcmp(lcode,'..--...-..')
            deco= [deco '?l' ];
        elseif strcmp(lcode,'..--..--')
            deco= [deco '?m' ];
        elseif strcmp(lcode,'..--..-.')
            deco= [deco '?n' ];
        elseif strcmp(lcode,'..--..---')
            deco= [deco '?o' ];
        elseif strcmp(lcode,'..--...--.')
            deco= [deco '?p' ];
        elseif strcmp(lcode,'..--..--.-')
            deco= [deco '?q' ];
        elseif strcmp(lcode,'..--...-.')
            deco= [deco '?r' ];
        elseif strcmp(lcode,'..--.....')
            deco= [deco '?s' ];
        elseif strcmp(lcode,'..--..-')
            deco= [deco '?t' ];
        elseif strcmp(lcode,'..--....-')
            deco= [deco '?u' ];
        elseif strcmp(lcode,'..--.....-')
            deco= [deco '?v' ];
        elseif strcmp(lcode,'..--...--')
            deco= [deco '?w' ];
        elseif strcmp(lcode,'..--..-..-')
            deco= [deco '?x' ];
        elseif strcmp(lcode,'..--..-.--')
            deco= [deco '?y' ];
        elseif strcmp(lcode,'..--..--..')
            deco= [deco '?z' ];
        elseif strcmp(lcode,'..--..-.-.--')
            deco= [deco '?!' ];
        elseif strcmp(lcode,'..--...--.-.')
            deco= [deco '?@' ];
        elseif strcmp(lcode,'..--..----.----')
            deco= [deco '?#' ];
        elseif strcmp(lcode,'..--.....-..-')
            deco= [deco '$$' ];
        elseif strcmp(lcode,'..--.....--..')
            deco= [deco '$%' ];
        elseif strcmp(lcode,'..--.....---')
            deco= [deco '?^' ];
        elseif strcmp(lcode,'..--...-...')
            deco= [deco '?&' ];
        elseif strcmp(lcode,'..--.....--..-')
            deco= [deco '?*' ];
        elseif strcmp(lcode,'..--..-.--.')
            deco= [deco '?(' ];
        elseif strcmp(lcode,'..--..-.--.-')
            deco= [deco '?)' ];
        elseif strcmp(lcode,'..--....--.-')
            deco= [deco '?_' ];
        elseif strcmp(lcode,'..--...--.-.')
            deco= [deco '?+' ];
        elseif strcmp(lcode,'..--....-')
            deco= [deco '?=' ];
        elseif strcmp(lcode,'..--..---...')
            deco= [deco '?:' ];
        elseif strcmp(lcode,'..--..-.-.-.')
            deco= [deco '?;' ];
        elseif strcmp(lcode,'..--....--..')
            deco= [deco '??' ];
        elseif strcmp(lcode,'..--..-..-.')
            deco= [deco '?/' ];
        elseif strcmp(lcode,'..--..-....-')
            deco= [deco '?\' ];
        elseif strcmp(lcode,'..--..-..-..-')
            deco= [deco '?|' ];
        elseif strcmp(lcode,'..--...----')
            deco= [deco '?1' ];
        elseif strcmp(lcode,'..--....---')
            deco= [deco '?2' ];
        elseif strcmp(lcode,'..--.....--')
            deco= [deco '?3' ];
        elseif strcmp(lcode,'..--......-')
            deco= [deco '?4' ];
        elseif strcmp(lcode,'..--.......')
            deco= [deco '?5' ];
        elseif strcmp(lcode,'..--..-....')
            deco= [deco '?6' ];
        elseif strcmp(lcode,'..--..--...')
            deco= [deco '?7' ];
        elseif strcmp(lcode,'..--..---..')
            deco= [deco '?8' ];
        elseif strcmp(lcode,'..--..----.')
            deco= [deco '?9' ];
        elseif strcmp(lcode,'..--..-----')
            deco= [deco '?0' ];
        elseif strcmp(lcode,'-..-.')
            deco= [deco '/' ];
        elseif strcmp(lcode,'-..-..-')
            deco= [deco '/a' ];
        elseif strcmp(lcode,'-..-...')
            deco= [deco '/b' ];
        elseif strcmp(lcode,'-..-.-.-.')
            deco= [deco '/c' ];
        elseif strcmp(lcode,'-..-.-..')
            deco= [deco '/d' ];
        elseif strcmp(lcode,'-..-..')
            deco= [deco '/e' ];
        elseif strcmp(lcode,'-..-...-.')
            deco=[deco '/f' ];
        elseif strcmp(lcode,'-..-.--.')
            deco= [deco '/g' ];
        elseif strcmp(lcode,'-..-.....')
            deco= [deco '/h' ];
        elseif strcmp(lcode,'-..-...')
            deco= [deco '/i' ];
        elseif strcmp(lcode,'-..-..---')
            deco= [deco '/j' ];
        elseif strcmp(lcode,'-..-.-.-')
            deco= [deco '/k' ];
        elseif strcmp(lcode,'-..-..-..')
            deco= [deco '/l' ];
        elseif strcmp(lcode,'-..-.--')
            deco= [deco '/m' ];
        elseif strcmp(lcode,'-..-.-.')
            deco= [deco '/n' ];
        elseif strcmp(lcode,'-..-.---')
            deco= [deco '/o' ];
        elseif strcmp(lcode,'-..-..--.')
            deco= [deco '/p' ];
        elseif strcmp(lcode,'-..-.--.-')
            deco= [deco '/q' ];
        elseif strcmp(lcode,'-..-..-.')
            deco= [deco '/r' ];
        elseif strcmp(lcode,'-..-....')
            deco= [deco '/s' ];
        elseif strcmp(lcode,'-..-.-')
            deco= [deco '/t' ];
        elseif strcmp(lcode,'-..-...-')
            deco= [deco '/u' ];
        elseif strcmp(lcode,'-..-....-')
            deco= [deco '/v' ];
        elseif strcmp(lcode,'-..-..--')
            deco= [deco '/w' ];
        elseif strcmp(lcode,'-..-.-..-')
            deco= [deco '/x' ];
        elseif strcmp(lcode,'-..-.-.--')
            deco= [deco '/y' ];
        elseif strcmp(lcode,'-..-.--..')
            deco= [deco '/z' ];
        elseif strcmp(lcode,'-..-.-.-.--')
            deco= [deco '/!' ];
        elseif strcmp(lcode,'-..-..--.-.')
            deco= [deco '/@' ];
        elseif strcmp(lcode,'-..-.----.----')
            deco= [deco '/#' ];
        elseif strcmp(lcode,'-..-....-..-')
            deco= [deco '/$' ];
        elseif strcmp(lcode,'-..-....--..')
            deco= [deco '/%' ];
        elseif strcmp(lcode,'-..-....---')
            deco= [deco '/^' ];
        elseif strcmp(lcode,'-..-..-...')
            deco= [deco '/&' ];
        elseif strcmp(lcode,'-..-....--..-')
            deco= [deco '/*' ];
        elseif strcmp(lcode,'-..-.-.--.')
            deco= [deco '/(' ];
        elseif strcmp(lcode,'-..-.-.--.-')
            deco= [deco '/)' ];
        elseif strcmp(lcode,'-..-...--.-')
            deco= [deco '/_' ];
        elseif strcmp(lcode,'-..-..--.-.')
            deco= [deco '/+' ];
        elseif strcmp(lcode,'-..-...-')
            deco= [deco '/=' ];
        elseif strcmp(lcode,'-..-.---...')
            deco= [deco '/:' ];
        elseif strcmp(lcode,'-..-.-.-.-.')
            deco= [deco '/;' ];
        elseif strcmp(lcode,'-..-...--..')
            deco= [deco '/?' ];
        elseif strcmp(lcode,'-..-.-..-.')
            deco= [deco '//' ];
        elseif strcmp(lcode,'-..-.-....-')
            deco= [deco '/\' ];
        elseif strcmp(lcode,'-..-.-..-..-')
            deco= [deco '/|' ];
        elseif strcmp(lcode,'-..-..----')
            deco= [deco '/1' ];
        elseif strcmp(lcode,'-..-...---')
            deco= [deco '/2' ];
        elseif strcmp(lcode,'-..-....--')
            deco= [deco '/3' ];
        elseif strcmp(lcode,'-..-.....-')
            deco= [deco '/4' ];
        elseif strcmp(lcode,'-..-......')
            deco= [deco '/5' ];
        elseif strcmp(lcode,'-..-.-....')
            deco= [deco '/6' ];
        elseif strcmp(lcode,'-..-.--...')
            deco= [deco '/7' ];
        elseif strcmp(lcode,'-..-.---..')
            deco= [deco '/8' ];
        elseif strcmp(lcode,'-..-.----.')
            deco= [deco '/9' ];
        elseif strcmp(lcode,'-..-.-----')
            deco= [deco '/0' ];
        elseif strcmp(lcode,'-....-')
            deco= [deco '\' ];
        elseif strcmp(lcode,'-....-.-')
            deco= [deco '\a' ];
        elseif strcmp(lcode,'-....-..')
            deco= [deco '\b' ];
        elseif strcmp(lcode,'-....--.-.')
            deco= [deco '\c' ];
        elseif strcmp(lcode,'-....--..')
            deco= [deco '\d' ];
        elseif strcmp(lcode,'-....-.')
            deco= [deco '\e' ];
        elseif strcmp(lcode,'-....-..-.')
            deco=[deco '\f' ];
        elseif strcmp(lcode,'-....---.')
            deco= [deco '\g' ];
        elseif strcmp(lcode,'-....-....')
            deco= [deco '\h' ];
        elseif strcmp(lcode,'-....-..')
            deco= [deco '\i' ];
        elseif strcmp(lcode,'-....-.---')
            deco= [deco '\j' ];
        elseif strcmp(lcode,'-....--.-')
            deco= [deco '\k' ];
        elseif strcmp(lcode,'-....-.-..')
            deco= [deco '\l' ];
        elseif strcmp(lcode,'-....---')
            deco= [deco '\m' ];
        elseif strcmp(lcode,'...-..- -.')
            deco= [deco '\n' ];
        elseif strcmp(lcode,'-....----')
            deco= [deco '\o' ];
        elseif strcmp(lcode,'-....-.--.')
            deco= [deco '\p' ];
        elseif strcmp(lcode,'-....---.-')
            deco= [deco '\q' ];
        elseif strcmp(lcode,'-....-.-.')
            deco= [deco '\r' ];
        elseif strcmp(lcode,'-....-...')
            deco= [deco '\s' ];
        elseif strcmp(lcode,'-....--')
            deco= [deco '\t' ];
        elseif strcmp(lcode,'-....-..-')
            deco= [deco '\u' ];
        elseif strcmp(lcode,'-....-...-')
            deco= [deco '\v' ];
        elseif strcmp(lcode,'-....-.--')
            deco= [deco '\w' ];
        elseif strcmp(lcode,'-....--..-')
            deco= [deco '\x' ];
        elseif strcmp(lcode,'-....--.--')
            deco= [deco '\y' ];
        elseif strcmp(lcode,'-....---..')
            deco= [deco '\z' ];
        elseif strcmp(lcode,'-....--.-.--')
            deco= [deco '\!' ];
        elseif strcmp(lcode,'-....-.--.-.')
            deco= [deco '\@' ];
        elseif strcmp(lcode,'-....-----.----')
            deco= [deco '\#' ];
        elseif strcmp(lcode,'-....-...-..-')
            deco= [deco '\$' ];
        elseif strcmp(lcode,'-....-...--..')
            deco= [deco '\%' ];
        elseif strcmp(lcode,'-....-...---')
            deco= [deco '\^' ];
        elseif strcmp(lcode,'-....-.-...')
            deco= [deco '\&' ];
        elseif strcmp(lcode,'-....-...--..-')
            deco= [deco '\*' ];
        elseif strcmp(lcode,'-....--.--.')
            deco= [deco '\(' ];
        elseif strcmp(lcode,'-....--.--.-')
            deco= [deco '\)' ];
        elseif strcmp(lcode,'-....-..--.-')
            deco= [deco '\_' ];
        elseif strcmp(lcode,'-....-.--.-.')
            deco= [deco '\+' ];
        elseif strcmp(lcode,'-....-..-')
            deco= [deco '\=' ];
        elseif strcmp(lcode,'-....----...')
            deco= [deco '\:' ];
        elseif strcmp(lcode,'-....--.-.-.')
            deco= [deco '\;' ];
        elseif strcmp(lcode,'-....-..--..')
            deco= [deco '\?' ];
        elseif strcmp(lcode,'-....--..-.')
            deco= [deco '\/' ];
        elseif strcmp(lcode,'-....--....-')
            deco= [deco '\\' ];
        elseif strcmp(lcode,'-....--..-..-')
            deco= [deco '\|' ];
        elseif strcmp(lcode,'-....-.----')
            deco= [deco '\1' ];
        elseif strcmp(lcode,'-....-..---')
            deco= [deco '\2' ];
        elseif strcmp(lcode,'-....-...--')
            deco= [deco '\3' ];
        elseif strcmp(lcode,'-....-....-')
            deco= [deco '\4' ];
        elseif strcmp(lcode,'-....-.....')
            deco= [deco '\5' ];
        elseif strcmp(lcode,'-....--....')
            deco= [deco '\6' ];
        elseif strcmp(lcode,'-....---...')
            deco= [deco '\7' ];
        elseif strcmp(lcode,'-....----..')
            deco= [deco '\8' ];
        elseif strcmp(lcode,'-....-----.')
            deco= [deco '\9' ];
        elseif strcmp(lcode,'-....------')
            deco= [deco '\0' ];
        elseif strcmp(lcode,'.-..-..-')
            deco= [deco '|' ];
        elseif strcmp(lcode,'.-..-..-.-')
            deco= [deco '|a' ];
        elseif strcmp(lcode,'.-..-..-..')
            deco= [deco '|b' ];
        elseif strcmp(lcode,'.-..-..--.-.')
            deco= [deco '|c' ];
        elseif strcmp(lcode,'.-..-..--..')
            deco= [deco '|d' ];
        elseif strcmp(lcode,'.-..-..-.')
            deco= [deco '|e' ];
        elseif strcmp(lcode,'.-..-..-..-.')
            deco=[deco '|f' ];
        elseif strcmp(lcode,'.-..-..---.')
            deco= [deco '|g' ];
        elseif strcmp(lcode,'.-..-..-....')
            deco= [deco '|h' ];
        elseif strcmp(lcode,'.-..-..-..')
            deco= [deco '|i' ];
        elseif strcmp(lcode,'.-..-..-.---')
            deco= [deco '|j' ];
        elseif strcmp(lcode,'.-..-..--.-')
            deco= [deco '|k' ];
        elseif strcmp(lcode,'.-..-..-.-..')
            deco= [deco '|l' ];
        elseif strcmp(lcode,'.-..-..---')
            deco= [deco '|m' ];
        elseif strcmp(lcode,'.-..-..--.')
            deco= [deco '|n' ];
        elseif strcmp(lcode,'.-..-..----')
            deco= [deco '|o' ];
        elseif strcmp(lcode,'.-..-..-.--.')
            deco= [deco '|p' ];
        elseif strcmp(lcode,'.-..-..---.-')
            deco= [deco '|q' ];
        elseif strcmp(lcode,'.-..-..-.-.')
            deco= [deco '|r' ];
        elseif strcmp(lcode,'.-..-..-...')
            deco= [deco '|s' ];
        elseif strcmp(lcode,'.-..-..--')
            deco= [deco '|t' ];
        elseif strcmp(lcode,'.-..-..-..-')
            deco= [deco '|u' ];
        elseif strcmp(lcode,'.-..-..-...-')
            deco= [deco '|v' ];
        elseif strcmp(lcode,'.-..-..-.--')
            deco= [deco '|w' ];
        elseif strcmp(lcode,'.-..-..--..-')
            deco= [deco '|x' ];
        elseif strcmp(lcode,'.-..-..--.--')
            deco= [deco '|y' ];
        elseif strcmp(lcode,'.-..-..---..')
            deco= [deco '|z' ];
        elseif strcmp(lcode,'.-..-..--.-.--')
            deco= [deco '|!' ];
        elseif strcmp(lcode,'.-..-..-.--.-.')
            deco= [deco '|@' ];
        elseif strcmp(lcode,'.-..-..-----.----')
            deco= [deco '|#' ];
        elseif strcmp(lcode,'.-..-..-...-..-')
            deco= [deco '|$' ];
        elseif strcmp(lcode,'.-..-..-...--..')
            deco= [deco '|%' ];
        elseif strcmp(lcode,'.-..-..-...---')
            deco= [deco '|^' ];
        elseif strcmp(lcode,'.-..-..-.-...')
            deco= [deco '|&' ];
        elseif strcmp(lcode,'.-..-..-...--..-')
            deco= [deco '|*' ];
        elseif strcmp(lcode,'.-..-..--.--.')
            deco= [deco '|(' ];
        elseif strcmp(lcode,'.-..-..--.--.-')
            deco= [deco '|)' ];
        elseif strcmp(lcode,'.-..-..-..--.-')
            deco= [deco '|_' ];
        elseif strcmp(lcode,'.-..-..-.--.-.')
            deco= [deco '|+' ];
        elseif strcmp(lcode,'.-..-..-..-')
            deco= [deco '|=' ];
        elseif strcmp(lcode,'.-..-..----...')
            deco= [deco '|:' ];
        elseif strcmp(lcode,'.-..-..--.-.-.')
            deco= [deco '|;' ];
        elseif strcmp(lcode,'.-..-..-..--..')
            deco= [deco '|?' ];
        elseif strcmp(lcode,'.-..-..--..-.')
            deco= [deco '|/' ];
        elseif strcmp(lcode,'.-..-..--....-')
            deco= [deco '|\' ];
        elseif strcmp(lcode,'.-..-..--..-..-')
            deco= [deco '||' ];
        elseif strcmp(lcode,'.-..-..-.----')
            deco= [deco '|1' ];
        elseif strcmp(lcode,'.-..-..-..---')
            deco= [deco '|2' ];
        elseif strcmp(lcode,'.-..-..-...--')
            deco= [deco '|3' ];
        elseif strcmp(lcode,'.-..-..-....-')
            deco= [deco '|4' ];
        elseif strcmp(lcode,'.-..-..-.....')
            deco= [deco '|5' ];
        elseif strcmp(lcode,'.-..-..--....')
            deco= [deco '|6' ];
        elseif strcmp(lcode,'.-..-..---...')
            deco= [deco '|7' ];
        elseif strcmp(lcode,'.-..-..----..')
            deco= [deco '|8' ];
        elseif strcmp(lcode,'.-..-..-----.')
            deco= [deco '|9' ];
        elseif strcmp(lcode,'.-..-..------')
            deco= [deco '|0' ];
                elseif strcmp(lcode,'-.-.--.----')
            deco= [deco '!1' ];
        elseif strcmp(lcode,'-.-.--..---')
            deco= [deco '!2' ];
        elseif strcmp(lcode,'-.-.--...--')
            deco= [deco '!3' ];
        elseif strcmp(lcode,'-.-.--....-')
            deco= [deco '!4' ];
        elseif strcmp(lcode,'-.-.--.....')
            deco= [deco '!5' ];
        elseif strcmp(lcode,'-.-.---....')
            deco= [deco '!6' ];
        elseif strcmp(lcode,'-.-.----...')
            deco= [deco '!7' ];
        elseif strcmp(lcode,'-.-.-----..')
            deco= [deco '!8' ];
        elseif strcmp(lcode,'-.-.------.')
            deco= [deco '!9' ];
        elseif strcmp(lcode,'...-..- -----')
            deco= [deco '!0' ];
                elseif strcmp(lcode,'.--.-..----')
            deco= [deco '@1' ];
        elseif strcmp(lcode,'.--.-...---')
            deco= [deco '@2' ];
        elseif strcmp(lcode,'.--.-....--')
            deco= [deco '@3' ];
        elseif strcmp(lcode,'.--.-.....-')
            deco= [deco '@4' ];
        elseif strcmp(lcode,'.--.-......')
            deco= [deco '@5' ];
        elseif strcmp(lcode,'.--.-.-....')
            deco= [deco '@6' ];
        elseif strcmp(lcode,'.--.-.--...')
            deco= [deco '@7' ];
        elseif strcmp(lcode,'.--.-.---..')
            deco= [deco '@8' ];
        elseif strcmp(lcode,'.--.-.----.')
            deco= [deco '@9' ];
        elseif strcmp(lcode,'.--.-.-----')
            deco= [deco '@0' ];
                elseif strcmp(lcode,'...-..- .----')
            deco= [deco '#1' ];
        elseif strcmp(lcode,'----.----..---')
            deco= [deco '#2' ];
        elseif strcmp(lcode,'----.----...--')
            deco= [deco '#3' ];
        elseif strcmp(lcode,'----.----....-')
            deco= [deco '#4' ];
        elseif strcmp(lcode,'----.----.....')
            deco= [deco '#5' ];
        elseif strcmp(lcode,'----.-----....')
            deco= [deco '#6' ];
        elseif strcmp(lcode,'----.------...')
            deco= [deco '#7' ];
        elseif strcmp(lcode,'----.-------..')
            deco= [deco '#8' ];
        elseif strcmp(lcode,'----.--------.')
            deco= [deco '#9' ];
        elseif strcmp(lcode,'----.---------')
            deco= [deco '#0' ];
                elseif strcmp(lcode,'...-..-.----')
            deco= [deco '$1' ];
        elseif strcmp(lcode,'...-..-..---')
            deco= [deco '$2' ];
        elseif strcmp(lcode,'...-..-...--')
            deco= [deco '$3' ];
        elseif strcmp(lcode,'...-..-....-')
            deco= [deco '$4' ];
        elseif strcmp(lcode,'...-..-.....')
            deco= [deco '$5' ];
        elseif strcmp(lcode,'...-..--....')
            deco= [deco '$6' ];
        elseif strcmp(lcode,'...-..---...')
            deco= [deco '$7' ];
        elseif strcmp(lcode,'...-..----..')
            deco= [deco '$8' ];
        elseif strcmp(lcode,'...-..-----.')
            deco= [deco '$9' ];
        elseif strcmp(lcode,'...-..------')
            deco= [deco '$0' ];
                elseif strcmp(lcode,'...--...----')
            deco= [deco '%1' ];
        elseif strcmp(lcode,'...--....---')
            deco= [deco '%2' ];
        elseif strcmp(lcode,'...--.....--')
            deco= [deco '%3' ];
        elseif strcmp(lcode,'...--......-')
            deco= [deco '%4' ];
        elseif strcmp(lcode,'...--.......')
            deco= [deco '%5' ];
        elseif strcmp(lcode,'...--..-....')
            deco= [deco '%6' ];
        elseif strcmp(lcode,'...--..--...')
            deco= [deco '%7' ];
        elseif strcmp(lcode,'...--..---..')
            deco= [deco '%8' ];
        elseif strcmp(lcode,'...--..----.')
            deco= [deco '%9' ];
        elseif strcmp(lcode,'...--..-----')
            deco= [deco '%0' ];
                elseif strcmp(lcode,'...---.----')
            deco= [deco '^1' ];
        elseif strcmp(lcode,'...---..---')
            deco= [deco '^2' ];
        elseif strcmp(lcode,'...---...--')
            deco= [deco '^3' ];
        elseif strcmp(lcode,'...---....-')
            deco= [deco '^4' ];
        elseif strcmp(lcode,'...---.....')
            deco= [deco '^5' ];
        elseif strcmp(lcode,'...----....')
            deco= [deco '^6' ];
        elseif strcmp(lcode,'...-----...')
            deco= [deco '^7' ];
        elseif strcmp(lcode,'...------..')
            deco= [deco '^8' ];
        elseif strcmp(lcode,'...-------.')
            deco= [deco '^9' ];
        elseif strcmp(lcode,'...--------')
            deco= [deco '^0' ];
                elseif strcmp(lcode,'........')
            deco= [deco '.' ];
        elseif strcmp(lcode,'.........-')
            deco= [deco '.a' ];
        elseif strcmp(lcode,'..........')
            deco= [deco '.b' ];
        elseif strcmp(lcode,'........-.-.')
            deco= [deco '.c' ];
        elseif strcmp(lcode,'........-..')
            deco= [deco '.d' ];
        elseif strcmp(lcode,'.........')
            deco= [deco '.e' ];
        elseif strcmp(lcode,'..........-.')
            deco=[deco '.f' ];
        elseif strcmp(lcode,'........--.')
            deco= [deco '.g' ];
        elseif strcmp(lcode,'............')
            deco= [deco '.h' ];
        elseif strcmp(lcode,'..........')
            deco= [deco '.i' ];
        elseif strcmp(lcode,'.........---')
            deco= [deco '.j' ];
        elseif strcmp(lcode,'........-.-')
            deco= [deco '.k' ];
        elseif strcmp(lcode,'.........-..')
            deco= [deco '.l' ];
        elseif strcmp(lcode,'........--')
            deco= [deco '.m' ];
        elseif strcmp(lcode,'........-.')
            deco= [deco '.n' ];
        elseif strcmp(lcode,'........---')
            deco= [deco '.o' ];
        elseif strcmp(lcode,'.........--.')
            deco= [deco '.p' ];
        elseif strcmp(lcode,'........--.-')
            deco= [deco '.q' ];
        elseif strcmp(lcode,'.........-.')
            deco= [deco '.r' ];
        elseif strcmp(lcode,'...........')
            deco= [deco '.s' ];
        elseif strcmp(lcode,'........-')
            deco= [deco '.t' ];
        elseif strcmp(lcode,'..........-')
            deco= [deco '.u' ];
        elseif strcmp(lcode,'...........-')
            deco= [deco '.v' ];
        elseif strcmp(lcode,'.........--')
            deco= [deco '.w' ];
        elseif strcmp(lcode,'........-..-')
            deco= [deco '.x' ];
        elseif strcmp(lcode,'........-.--')
            deco= [deco '.y' ];
        elseif strcmp(lcode,'........--..')
            deco= [deco '.z' ];
        elseif strcmp(lcode,'........-.-.--')
            deco= [deco '.!' ];
        elseif strcmp(lcode,'.........--.-.')
            deco= [deco '.@' ];
        elseif strcmp(lcode,'........----.----')
            deco= [deco '.#' ];
        elseif strcmp(lcode,'...........-..-')
            deco= [deco '.$' ];
        elseif strcmp(lcode,'...........--..')
            deco= [deco '.%' ];
        elseif strcmp(lcode,'...........---')
            deco= [deco '.^' ];
        elseif strcmp(lcode,'..........-...')
            deco= [deco '.&' ];
        elseif strcmp(lcode,'...........--..-')
            deco= [deco '.*' ];
        elseif strcmp(lcode,'........-.--.')
            deco= [deco '.(' ];
        elseif strcmp(lcode,'........-.--.-')
            deco= [deco '.)' ];
        elseif strcmp(lcode,'..........--.-')
            deco= [deco '._' ];
        elseif strcmp(lcode,'.........--.-.')
            deco= [deco '.+' ];
        elseif strcmp(lcode,'..........-')
            deco= [deco '.=' ];
        elseif strcmp(lcode,'........---...')
            deco= [deco '.:' ];
        elseif strcmp(lcode,'........-.-.-.')
            deco= [deco '.;' ];
        elseif strcmp(lcode,'..........--..')
            deco= [deco '.?' ];
        elseif strcmp(lcode,'........-..-.')
            deco= [deco './' ];
        elseif strcmp(lcode,'........-....-')
            deco= [deco '.\' ];
        elseif strcmp(lcode,'........-..-..-')
            deco= [deco '.|' ];
        elseif strcmp(lcode,'.........----')
            deco= [deco '.1' ];
        elseif strcmp(lcode,'..........---')
            deco= [deco '.2' ];
        elseif strcmp(lcode,'...........--')
            deco= [deco '.3' ];
        elseif strcmp(lcode,'............-')
            deco= [deco '.4' ];
        elseif strcmp(lcode,'.............')
            deco= [deco '.5' ];
        elseif strcmp(lcode,'........-....')
            deco= [deco '.6' ];
        elseif strcmp(lcode,'........--...')
            deco= [deco '.7' ];
        elseif strcmp(lcode,'........---..')
            deco= [deco '.8' ];
        elseif strcmp(lcode,'........----.')
            deco= [deco '.9' ];
        elseif strcmp(lcode,'........-----')
            deco= [deco '.0' ];
      end
  
  end
  lcode =[];
    else
        lcode=[lcode code(j)];
    end
    if strcmp(code(j),'/')
        %fprintf(' ');
        deco=[deco ' '];
            end
end
set(handles.text3,'string',deco);

function pushbutton6_Callback(hObject, eventdata, handles);
set(handles.text2,'string','');
set(handles.text3,'string','');
        
