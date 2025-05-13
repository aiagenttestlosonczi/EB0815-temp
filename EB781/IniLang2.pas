unit IniLang2;

interface

uses Windows, SysUtils, Classes, Forms, stdCtrls, typInfo,Dialogs,
	  extCtrls, iniFiles, Controls,CheckLst,Grids,AdvGrid;

const
	sep='*|*';   //separator for multiline messages

	HU='Hungarian';
	EN='English';
	FR='French';
	SP='Spanish';
	CU='Custom';
	GE='German';
	CN='Chinese';


//   //add what you want

var
  CurrentLNG:string=EN;
	CL:TMemIniFile;   //Global variable for current language
  DefaultMes:TMemIniFile; //Global default message
//user procs
function  loadIni(nom:string):TMemIniFile;overload;

procedure fillCustomIni;
procedure fillLangIni(LangFile:string);

procedure fillProps(TC:array of TComponent;ini:TMemIniFile);
function  misc(KEY,DEF:string):string;

//utilities
procedure searchStr(var ini:TIniFile);
function  getProp(comp:TComponent;prop:string):string;
procedure setProp(comp:TComponent;{const }prop,value:string);
function  HasProperty(comp:TComponent;prop:string):boolean;


implementation



function loadIni(nom:string):TMemIniFile;
var
	chemin:string;
begin
   chemin:=extractFileDir(application.exeName)+'\'+nom+'.LNG';
   if not fileExists(chemin) then
   	result:=nil
   else
		begin
      result:=TMemIniFile.create(chemin);
      CurrentLNG:=nom;
    end;
end;



procedure fillCustomIni;
begin
  fillLangIni(CU);
end;

procedure fillLangIni(LangFile:string);

var
	ini:TIniFile;
   i,j,k,l,m:integer;
   fiche,cmpt:TComponent;
   val,comp,nomComp:string;
begin

  LangFile:=extractFileDir(application.exeName)+'\'+LangFile+'.SLNG';

  if FileExists (LangFile)
    then DeleteFile (LangFile) ;

	ini:=TIniFile.create(LangFile);

  for i := 0 to application.ComponentCount - 1 do
   begin
    	fiche:=application.Components[i];
      nomComp:=fiche.Name;

    	if HasProperty(fiche,'Caption') and
      not (nomComp=getProp(fiche,'Caption')) then
  		ini.writeString(nomComp,nomComp+'.Caption',
      					 getProp(fiche,'Caption'));
      for j:=0 to fiche.componentCount-1 do
      begin
      	cmpt:=fiche.Components[j];

        if (cmpt.Tag=-1) then Continue;

        nomComp := cmpt.name;

        if HasProperty(cmpt, 'Caption') and not (nomComp = getProp(cmpt, 'Caption')) and not (getProp(cmpt, 'Caption') = '-') and not (getProp(cmpt, 'Caption') = '') then
          begin
             ini.writeString(fiche.Name, fiche.Name + '.' + nomComp + '.Caption', getProp(cmpt, 'Caption'));
          end;

        if HasProperty(cmpt, 'Hint') and (getProp(cmpt, 'Hint') <> '') then
          begin
            ini.writeString(fiche.Name, fiche.Name + '.' + nomComp + '.Hint', getProp(cmpt, 'Hint'));
           // continue;
          end;

        if (cmpt is TCustomMemo) then
          begin
              for k := 0 to TCustomMemo(cmpt).Lines.count - 1 do
                begin
                  val := TCustomMemo(cmpt).Lines[k];
                  if val = nomComp then
                    break;
                  comp := nomComp + '.Lines[' + intToStr(k) + ']';
                  ini.writeString(fiche.Name, fiche.Name + '.' + comp, val);
                end;
              Continue;
          end;

        if (cmpt is TRadioGroup) then
          begin
            for l := 0 to TRadioGroup(cmpt).Items.Count - 1 do
              begin
                val := TRadioGroup(cmpt).Items[l];
                comp := nomComp + '.Items[' + IntToStr(l) + ']';
                ini.writeString(fiche.Name, fiche.Name + '.' + comp, val);
              end;
            continue;
          end;

        if (cmpt is TComboBox) then               //save col header
           begin
             for m := 0 to TComboBox(cmpt).Items.Count - 1 do
                begin
                  val := TComboBox(cmpt).Items[m];
                  comp := nomComp + '.Items[' + IntToStr(m) + ']';
                  ini.writeString(fiche.Name, fiche.Name + '.' + comp, val);
                end;
             Continue;
           end;


        if (cmpt is TCheckListBox) then
          begin
            for m := 0 to TCheckListBox(cmpt).Items.Count - 1 do    //save items
              begin
                val := TCheckListBox(cmpt).Items[m];
                comp := nomComp + '.Items[' + IntToStr(m) + ']';
                ini.writeString(fiche.Name, fiche.Name + '.' + comp, val);
              end;
            Continue;
          end;

        if (cmpt is TStringGrid) then
        begin
          if (cmpt.Tag and $1) > 0 then        //save col header
            for m := 0 to TStringGrid(cmpt).ColCount - 1 do
            begin
              val := TStringGrid(cmpt).Cells[m, 0];
              comp := nomComp + '.Cells[' + IntToStr(m) + ',0]';
              ini.writeString(fiche.Name, fiche.Name + '.' + comp, val);
            end;
          if (cmpt.Tag and $2) > 0 then        //save row header
            for m := 0 to TStringGrid(cmpt).RowCount - 1 do
            begin
              val := TStringGrid(cmpt).Cells[0, m];
              comp := nomComp + '.Cells[0,' + IntToStr(m) + ']';
              ini.writeString(fiche.Name, fiche.Name + '.' + comp, val);
            end;
          Continue;
        end;

      end; //Tag

   end;



   searchStr(ini);    //write resourcestring to [misc]

   ini.free;
end;



procedure fillProps(TC:array of TComponent;ini:TMemIniFile);
var
   i,i2,i3,i4,tab:integer;
   comp,fiche:TComponent;
   s,s1,s2,s3,s4,s5:string;
begin

   for tab:=0 to high(TC) do
     begin
        try
          fiche:=TC[tab];
          if fiche=nil then continue;

          s:=ini.readString(fiche.name,fiche.name+'.Caption','');
          if s<>'' then TForm(fiche).caption:=s;

          for i:=0 to fiche.componentCount-1 do
            begin
                comp:=fiche.Components[i];
                if comp.Tag<>-1 then
                  begin
                   s1:=ini.readString(fiche.name,fiche.name+'.'+comp.name+'.Caption','');
                   if s1<>'' then setProp(comp,'Caption',s1);

                   s2:=ini.readString(fiche.name,fiche.name+'.'+comp.name+'.Hint','');
                   if s2<>'' then setProp(comp,'Hint',s2);



                   if comp is TCustomMemo then
                    begin
                        TCustomMemo(comp).Lines.Clear;
                        i2:=0;
                        while i2>=0 do                                          //PJ
                          begin
                            s3:=ini.readString(fiche.name,fiche.name+'.'+comp.name+'.lines['+intToStr(i2)+']','fsdef');
                            inc(i2);
                            if s3<>'fsdef' then TCustomMemo(comp).lines.Append(s3)
                                           else i2:=-1;
                          end;
                        continue;
                     end;


                   if comp is TRadioGroup then
                    for i3:=0 to TRadioGroup(comp).items.count-1 do
                      begin
                        s4:=ini.readString(fiche.name,fiche.name+'.'+comp.name+'.items['+intToStr(i3)+']','');
                         if s4<>'' then TRadioGroup(comp).items[i3]:=s4;
                         Continue;
                      end;

                  if comp is TComboBox then
                    for i4:=0 to TComboBox(comp).items.count-1 do
                      begin
                        s5:=ini.readString(fiche.name,fiche.name+'.'+comp.name+'.items['+IntToStr(i4)+']','');
                        if s5<>'' then TComboBox(comp).items[i4]:=s5;
                        Continue;
                      end;

                  if comp is TCheckListBox then
                    for i4:=0 to TCheckListBox(comp).items.count-1 do
                      begin
                        s5:=ini.readString(fiche.name,fiche.name+'.'+comp.name+'.items['+IntToStr(i4)+']','');
                        if s5<>'' then TCheckListBox(comp).items[i4]:=s5;
                        Continue;
                      end;



                   if (comp is TStringGrid) then
                    begin
                      if (comp.Tag and $1) > 0 then        //load col header
                        for i4 := 0 to TStringGrid(comp).ColCount - 1 do
                          begin
                            s5:=ini.readString(fiche.name,fiche.name+'.'+comp.name+'.Cells[' + IntToStr(i4) + ',0]','');
                            if s5<>'' then TStringGrid(comp).Cells[i4,0]:=s5;
                          end;
                      if (comp.Tag and $2) > 0 then        //load row header
                        for i4 := 0 to TStringGrid(comp).RowCount - 1 do
                          begin
                            s5:=ini.readString(fiche.name,fiche.name+'.'+comp.name+'.Cells[0,' + IntToStr(i4) + ']','');
                            if s5<>'' then TStringGrid(comp).Cells[0,i4]:=s5;
                          end;
                      Continue;
                    end;

                  end;
              end;
        except;   end;


     end;
end;

{Translates a miscellaneous message in the current language.
The VAL parameter is the identification name of your string in a const or
resourcestring section in any file of your project.
The KEY parameter is the keyname of your string in the 'Misc' ini file section.
VAL value is used if no ini language file is present or loaded
ie it's your design-time language).
KEY is used otherwise to display the message in the current ini language.
Synthax : showMessage(misc('Msg21',Msg21));   //KEY, DEFVal
This function uses the separator *|* to restore multiline messages}
//function misc(VAL,KEY:string):string;
function misc(KEY,DEF:string):string;
var
	res,tempRes:string;
   TS:array of string;
   x:integer;
begin
 	if CL=nil then
   	  result:=DEF
   else
    begin
       result:=CL.readString('Misc',KEY,DEF);  //
       if pos(sep,result)>0 then  //single line text
           begin
              res:=Result;
              setLength(TS,15);  //increase this value if necessary for you
              x:=low(TS);
              tempRes:='';
              repeat
                 TS[x]:=copy(result,1,pos(sep,result)-1);    //
                 if tempRes='' then tempRes:=TS[x]
                 else tempRes:=tempRes+#13#10+TS[x];
                 result:=copy(result,pos(sep,result)+3,length(result));
              until pos(sep,result)=0;
              TS:=nil;
              Result:=tempRes+#13#10+result;
           end;
    end;

  Result:= StringReplace(result,'\n',#13#10,[rfReplaceAll]);

  end;

{Your text strings must be stored in 'const' or 'resourcestring' sections
in your source files to be found by this procedure and saved in the ini file.
Prepare a little bit your code to make the job easier. For instance don't
write : 'if edit1.text='' then'
but : 'if edit.text= '' then' (with a space between = and the first ')
Strings with CR/LF (#13#10) will be saved in a unique key value, the different
lines of the message being separated by a *|* sequence}

procedure searchStr(var ini:TIniFile);
var
	rep:string;
	sr:TSearchRec;
   F:TextFile;
   //line:
   ligne,temp,tempL:string;
   line:UnicodeString;
   strList:TStringList;
   x,y:integer;
   Actuar, cambios : boolean ;
begin
	rep:=extractFileDir(application.exeName)+'\';
   strList:=TStringList.create;

   {Search string resources in pas files}
	if findFirst(rep+'*.pas',faAnyFile,sr)=0 then
   	repeat
      	if (sr.name='IniLang2.pas') then findNext(sr);
      	    assignFile(F,sr.name);
        reset(F);
        Actuar:=false;

			  while not eof(F) do
         begin
         	  readln(F,line);
            //line:=UTF8ToUnicodeString(line);
            line:=trim(line);

            if LowerCase(line) = 'resourcestring'// 'implementation'
               then Actuar := true ;

            if LowerCase(line) = 'const'// 'implementation'
               then break;

            if LowerCase(line) = 'implementation'
               then break;

          if Actuar then
             begin
                if pos('=''',line)>0 then strList.add(line);

                if (pos('''',line)=1) or (pos('+',line)=1) or (pos('#',line)=1) then
                  strList.add('bis'+line); //'bis'-->temporary prefix for
            end;                           //multiline strings
          end;

         closeFile(F);
         //fileClose(sr.findHandle);
      until findNext(sr)<>0;      //Next .pas file

   findClose(sr);

   //copy multiline messages on a unique key value
   for x:=strList.count-1 downto 0 do
      if pos('bis',strList[x])=1 then
      begin
      	tempL:=strList[x];
      	tempL:=strList[x-1]+copy(tempL,4,length(tempL));
         strList[x-1]:=tempL;
         strList.delete(x);
         continue;
      end;

   {Deletes useless caracters in ini string format --> ; ' ''
   Also separates multilines messages with the *|* separator}
   for x:=0 to strList.count-1 do
   begin
   	ligne:=strList[x];
      delete(ligne,length(ligne)-1,2);
      delete(ligne,pos('=',ligne)+1,1);
      if pos('''''',ligne)>0 then
      	repeat
      		delete(ligne,pos('''''',ligne),1);
         until pos('''''',ligne)=0;
      strList[x]:=ligne;
      temp:=strList.values[strList.names[x]];
      if pos('''+',temp)=0 then
      	ini.writeString('Misc',strList.names[x],temp)
      else
      begin
      	repeat
      		y:=pos('''+',temp);
         		repeat
            		delete(temp,y,1);
            	until temp[y]='''';
         	temp:=copy(temp,1,y-1)+sep+copy(temp,y+1,length(temp));
      	until pos('''+',temp)=0;
      	ini.writeString('Misc',strList.names[x],temp);
   	end;
   end;

   strList.free;
end;

//Backs up the prop property value of the comp component
function getProp(comp:TComponent;prop:string):string;
var
	ppi:PPropInfo;
begin
	ppi:=getPropInfo(comp.classInfo,prop);
   if ppi<>nil then
   	result:=getStrProp(comp,ppi)
   else
   	result:='';
end;

//Assign the value value to prop property of comp component
procedure setProp(comp:TComponent;{const }prop,value:string);
var
	ppi:PPropInfo;
begin
	if value<>'' then
   begin
   	ppi:=getPropInfo(comp.classInfo,prop);
      if ppi<>nil then setStrProp(comp,ppi,value);
   end;
end;

//True if prop property exists for comp component
function HasProperty(comp:TComponent;prop:string):boolean;
begin
	result:=(getPropInfo(comp.classInfo,prop)<>nil) and (comp.name<>'');
end;


end.
