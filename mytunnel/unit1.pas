unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls,
  Process, DefaultTranslator, Buttons, IniFiles;

type

  { TMainForm }

  TMainForm = class(TForm)
    Button1: TButton;
    Button2: TButton;
    Button3: TButton;
    Button4: TButton;
    Edit1: TEdit;
    Edit10: TEdit;
    Edit11: TEdit;
    Edit12: TEdit;
    Edit2: TEdit;
    Edit3: TEdit;
    Edit4: TEdit;
    Edit5: TEdit;
    Edit6: TEdit;
    Edit7: TEdit;
    Edit8: TEdit;
    Edit9: TEdit;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    HidePassBtn: TSpeedButton;
    HidePassBtn1: TSpeedButton;
    Image1: TImage;
    Image2: TImage;
    Label1: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Shape1: TShape;
    Shape2: TShape;
    ShellBtn: TSpeedButton;
    ShellBtn1: TSpeedButton;
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure FormClose(Sender: TObject; var CloseAction: TCloseAction);
    procedure FormCreate(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure HidePassBtn1Click(Sender: TObject);
    procedure RunCommandASync(const CmdLine: string);
    procedure SaveSettings;
    procedure LoadSettings;
    procedure SaveConnection;
    procedure SaveConnection2;
    procedure HidePassBtnClick(Sender: TObject);
    procedure ShellBtn1Click(Sender: TObject);
    procedure ShellBtnClick(Sender: TObject);

  private

  public
    // Для работы с ~/.ssh/known_hosts SERVER_IP_PREV, SERVER_PORT_PREV, SERVER_IP_PREV2, SERVER_PORT_PREV2
    CONF: string;

  end;

resourcestring
  SLocalPortIsBusy = 'Local port is in use by another connection!';


var
  MainForm: TMainForm;

implementation

uses StatusTRD;

  {$R *.lfm}

  { TMainForm }


//Сохранение настроек формы
procedure TMainForm.SaveSettings;
var
  Ini: TIniFile;
begin
  Ini := TIniFile.Create(CONF);
  try
    Ini.WriteInteger('MainForm', 'Top', MainForm.Top);
    Ini.WriteInteger('MainForm', 'Left', MainForm.Left);
    Ini.WriteInteger('MainForm', 'Width', MainForm.Width);
    Ini.WriteInteger('MainForm', 'Height', MainForm.Height);
  finally
    Ini.Free;
  end;
end;

//Загрузка настроек формы
procedure TMainForm.LoadSettings;
var
  Ini: TIniFile;
begin
  //  if not FileExists(CONF) then Exit;
  Ini := TIniFile.Create(CONF);
  try
    MainForm.Top := Ini.ReadInteger('MainForm', 'Top', MainForm.Top);
    MainForm.Left := Ini.ReadInteger('MainForm', 'Left', MainForm.Left);
    MainForm.Width := Ini.ReadInteger('MainForm', 'Width', MainForm.Width);
    MainForm.Height := Ini.ReadInteger('MainForm', 'Height', MainForm.Height);

    //Данные соединения - 1
    Edit1.Text := Ini.ReadString('Connection', 'Edit1', Edit1.Text);
    Edit2.Text := Ini.ReadString('Connection', 'Edit2', Edit2.Text);
    Edit3.Text := Ini.ReadString('Connection', 'Edit3', Edit3.Text);
    Edit4.Text := Ini.ReadString('Connection', 'Edit4', Edit4.Text);
    Edit5.Text := Ini.ReadString('Connection', 'Edit5', Edit5.Text);
    Edit6.Text := Ini.ReadString('Connection', 'Edit6', Edit6.Text);

    //Данные соединения - 2
    Edit7.Text := Ini.ReadString('Connection', 'Edit7', Edit7.Text);
    Edit8.Text := Ini.ReadString('Connection', 'Edit8', Edit8.Text);
    Edit9.Text := Ini.ReadString('Connection', 'Edit9', Edit9.Text);
    Edit10.Text := Ini.ReadString('Connection', 'Edit10', Edit10.Text);
    Edit11.Text := Ini.ReadString('Connection', 'Edit11', Edit11.Text);
    Edit12.Text := Ini.ReadString('Connection', 'Edit12', Edit12.Text);

  finally
    Ini.Free;
  end;
end;

//Сохранение данных Cоединения - 1 только по нажатию Start
procedure TMainForm.SaveConnection;
var
  Ini: TIniFile;
begin
  Ini := TIniFile.Create(CONF);
  try
    //Данные соединения - 1
    Ini.WriteString('Connection', 'Edit1', Edit1.Text);
    Ini.WriteString('Connection', 'Edit2', Edit2.Text);
    Ini.WriteString('Connection', 'Edit3', Edit3.Text);
    Ini.WriteString('Connection', 'Edit4', Edit4.Text);
    Ini.WriteString('Connection', 'Edit5', Edit5.Text);
    Ini.WriteString('Connection', 'Edit6', Edit6.Text);

  finally
    Ini.Free;
  end;
end;

//Сохранение данных Cоединения - 2 только по нажатию Start2
procedure TMainForm.SaveConnection2;
var
  Ini: TIniFile;
begin
  Ini := TIniFile.Create(CONF);
  try
    //Данные соединения - 2
    Ini.WriteString('Connection', 'Edit7', Edit7.Text);
    Ini.WriteString('Connection', 'Edit8', Edit8.Text);
    Ini.WriteString('Connection', 'Edit9', Edit9.Text);
    Ini.WriteString('Connection', 'Edit10', Edit10.Text);
    Ini.WriteString('Connection', 'Edit11', Edit11.Text);
    Ini.WriteString('Connection', 'Edit12', Edit12.Text);

  finally
    Ini.Free;
  end;
end;

//Скрытие / Показ пароля
procedure TMainForm.HidePassBtnClick(Sender: TObject);
begin
  if Edit4.PasswordChar = #0 then Edit4.PasswordChar := '*'
  else
    Edit4.PasswordChar := #0;
end;


//Быстрый терминал - 2
//sshpass -p 'пароль' ssh -o ServerAliveInterval=60 -o StrictHostKeyChecking=no -p порт_ssh пользователь@ip_сервера
procedure TMainForm.ShellBtn1Click(Sender: TObject);
var
  S: TStringList;
begin
  //Уборка полей
  Edit7.Text := Trim(Edit7.Text);
  Edit8.Text := Trim(Edit8.Text);
  Edit9.Text := Trim(Edit9.Text);
  Edit10.Text := Trim(Edit10.Text);

  if (Edit7.Text = '') or (Edit8.Text = '') or (Edit9.Text = '') or
    (Edit10.Text = '') then Exit;

  S := TStringList.Create; // Создаём строго перед try
  try
    S.Add('#!/bin/bash');
    S.Add('');
    S.Add('sshpass -p ' + QuotedStr(Edit10.Text) + ' ' +
      'ssh -o ServerAliveInterval=60 -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -p '
      + Edit8.Text + ' ' + Edit9.Text + '@' + Edit7.Text);

    S.SaveToFile(GetUserDir + '.config/mytunnel/mytunnel-shell2.sh');

    //Сохраняем данные Подключения - 2
    SaveConnection2;

    RunCommandASync(
      'chmod 700 ~/.config/mytunnel ~/.config/mytunnel/*.sh; gio launch /usr/share/applications/mytunnel-shell2.desktop');
  finally
    S.Free;
  end;
end;

//Быстрый терминал - 1
//sshpass -p 'пароль' ssh -o ServerAliveInterval=60 -o StrictHostKeyChecking=no -p порт_ssh пользователь@ip_сервера
procedure TMainForm.ShellBtnClick(Sender: TObject);
var
  S: TStringList;
begin
  // Сначала уборка и проверка, до создания объектов
  Edit1.Text := Trim(Edit1.Text);
  Edit2.Text := Trim(Edit2.Text);
  Edit3.Text := Trim(Edit3.Text);
  Edit4.Text := Trim(Edit4.Text);

  if (Edit1.Text = '') or (Edit2.Text = '') or (Edit3.Text = '') or
    (Edit4.Text = '') then Exit;

  S := TStringList.Create; // Создаём строго перед try
  try
    S.Add('#!/bin/bash');
    S.Add('');
    S.Add('sshpass -p ' + QuotedStr(Edit4.Text) + ' ' +
      'ssh -o ServerAliveInterval=60 -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -p '
      + Edit2.Text + ' ' + Edit3.Text + '@' + Edit1.Text);

    S.SaveToFile(GetUserDir + '.config/mytunnel/mytunnel-shell.sh');

    //Сохраняем данные Подключения - 1
    SaveConnection;

    RunCommandASync(
      'chmod 700 ~/.config/mytunnel ~/.config/mytunnel/*.sh; gio launch /usr/share/applications/mytunnel-shell.desktop');
  finally
    S.Free;
  end;
end;

//Cинхронное выполнение команд
procedure TMainForm.RunCommandASync(const CmdLine: string);
var
  AProcess: TProcess;
begin
  AProcess := TProcess.Create(nil);
  try
    AProcess.Executable := 'bash';
    AProcess.Parameters.Add('-c');
    AProcess.Parameters.Add(CmdLine);

    // Асинхронный запуск
    //   AProcess.Options := [poWaitOnExit];
    AProcess.Execute; // сразу возвращается

  finally
    AProcess.Free;
  end;
end;

procedure TMainForm.FormCreate(Sender: TObject);
var
  bmp: TBitmap;
begin
  bmp := TBitmap.Create;
  try
    bmp.PixelFormat := pf32bit;
    bmp.Assign(Image1.Picture.Graphic);
    Application.Icon.Assign(bmp);
  finally
    bmp.Free;
  end;

  if not DirectoryExists(GetUserDir + '.config/mytunnel') then
    ForceDirectories(GetUserDir + '.config/mytunnel');

  //Конфигурация
  CONF := GetUserDir + '.config/mytunnel/mytunnel.conf';
end;

//Равная высота GroupBox's
procedure TMainForm.FormResize(Sender: TObject);
begin
  GroupBox1.Height := MainForm.Height div 2 - 10;
  GroupBox2.Height := GroupBox1.Height;

  // mainform.Caption := IntToStr(GroupBox1.Height) + '   ' + IntToStr(GroupBox2.Height);
end;

//Старт Соединение - 1
procedure TMainForm.Button1Click(Sender: TObject);
var
  S: TStringList;
begin
  //Уборка полей
  Edit1.Text := Trim(Edit1.Text);
  Edit2.Text := Trim(Edit2.Text);
  Edit3.Text := Trim(Edit3.Text);
  Edit4.Text := Trim(Edit4.Text);
  Edit5.Text := Trim(Edit5.Text);
  Edit6.Text := Trim(Edit6.Text);

  //Порт занят другим соединением?
  if Edit6.Text = Edit12.Text then
  begin
    MessageDlg(SLocalPortIsBusy, mtWarning, [mbOK], 0);
    Exit;
  end;

  if (Edit1.Text = '') or (Edit2.Text = '') or (Edit3.Text = '') or
    (Edit4.Text = '') or (Edit5.Text = '') or (Edit6.Text = '') then Exit;

  S := TStringList.Create;
  try
    //Создаём пускач
    S.Add('#!/bin/bash');
    S.Add('');

    // Для работы с ~/.ssh/known_hosts
   {
    //Если это не первый запуск
   if (SERVER_IP_PREV <> '') and (SERVER_PORT_PREV <> '') then
    begin
      //Очищаем старые ключи (переменные уже в памяти после загрузки формы)
      if SERVER_PORT_PREV = '22' then
        S.Add('ssh-keygen -R "' + SERVER_IP_PREV + '" 2>/dev/null')
      else
        S.Add('ssh-keygen -R "[' + SERVER_IP_PREV + ']:' + SERVER_PORT_PREV +
          '" 2>/dev/null');

      S.Add('');
    end;

    //Получаем ключи с сервера (если сервер переустанавливался и сменил ip)
    S.Add('ssh-keyscan -q -p "' + Edit2.Text + '" "' + Edit1.Text +
      '" >> ~/.ssh/known_hosts');

    S.Add('');
    }

    //-o StrictHostKeyChecking=accept-new или -o StrictHostKeyChecking=no
    //-o ssh -o ServerAliveInterval=30 -o ServerAliveCountMax=3 - контроль туннеля каждые 60 секунд
    //-o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null - отключить использование ~/.ssh/known_hosts
    S.Add('exec sshpass -p ' + QuotedStr(Edit4.Text) +
      ' ssh -o ConnectTimeout=10 -o ServerAliveInterval=30 -o ServerAliveCountMax=3 -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o ExitOnForwardFailure=yes -N -p ' + Edit2.Text + ' -L ' + Edit6.Text + ':127.0.0.1:' + Edit5.Text + ' root@' + Edit1.Text);

    S.SaveToFile(GetUserDir + '.config/mytunnel/start.sh');

    //Запоминаем новые данные переменных для последующей чистки
  {  SERVER_IP_PREV := Edit1.Text;
    SERVER_PORT_PREV := Edit2.Text;
  }

    //Сохраняем данные Подключения - 1
    SaveConnection;

    // killall -9 sshpass mytunnel.sh; - уже в mytunnel.service
    RunCommandASync(
      'chmod 700 ~/.config/mytunnel ~/.config/mytunnel/*.sh; chmod 600 ~/.config/mytunnel/mytunnel.conf; '
      + 'systemctl --user restart mytunnel && systemctl --user enable mytunnel');

  finally
    S.Free;
  end;
end;

//Останов Соединение - 1
procedure TMainForm.Button2Click(Sender: TObject);
begin
  RunCommandASync(
    'systemctl --user stop mytunnel.service; systemctl --user disable mytunnel; pkill -f "ssh.*-L '
    + Edit6.Text + ':127.0.0.1:' + Edit5.Text + '"');
end;

//Старт Соединение - 2
procedure TMainForm.Button3Click(Sender: TObject);
var
  S: TStringList;
begin
  //Уборка полей
  Edit7.Text := Trim(Edit7.Text);
  Edit8.Text := Trim(Edit8.Text);
  Edit9.Text := Trim(Edit9.Text);
  Edit10.Text := Trim(Edit10.Text);
  Edit11.Text := Trim(Edit11.Text);
  Edit12.Text := Trim(Edit12.Text);

  //Порт занят другим соединением?
  if Edit12.Text = Edit6.Text then
  begin
    MessageDlg(SLocalPortIsBusy, mtWarning, [mbOK], 0);
    Exit;
  end;

  if (Edit7.Text = '') or (Edit8.Text = '') or (Edit9.Text = '') or
    (Edit10.Text = '') or (Edit11.Text = '') or (Edit12.Text = '') then Exit;

  S := TStringList.Create;
  try
    //Создаём пускач
    S.Add('#!/bin/bash');
    S.Add('');

    // Для работы с ~/.ssh/known_hosts
  {  //Если это не первый запуск
    if (SERVER_IP_PREV2 <> '') and (SERVER_PORT_PREV2 <> '') then
    begin
      //Очищаем старые ключи (переменные уже в памяти после загрузки формы)
      if SERVER_PORT_PREV2 = '22' then
        S.Add('ssh-keygen -R "' + SERVER_IP_PREV2 + '" 2>/dev/null')
      else
        S.Add('ssh-keygen -R "[' + SERVER_IP_PREV2 + ']:' + SERVER_PORT_PREV2 +
          '" 2>/dev/null');

      S.Add('');
    end;

    //Получаем ключи с сервера (если сервер переустанавливался и сменил ip)
    S.Add('ssh-keyscan -q -p "' + Edit8.Text + '" "' + Edit7.Text +
      '" >> ~/.ssh/known_hosts');

    S.Add('');

  }

    //-o StrictHostKeyChecking=accept-new или -o StrictHostKeyChecking=no
    //-o ssh -o ServerAliveInterval=30 -o ServerAliveCountMax=3 - контроль туннеля каждые 60 секунд
    //-o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null - отключить использование ~/.ssh/known_hosts
    S.Add('exec sshpass -p ' + QuotedStr(Edit10.Text) +
      ' ssh -o ConnectTimeout=10 -o ServerAliveInterval=30 -o ServerAliveCountMax=3 -o StrictHostKeyChecking=no -o UserKnownHostsFile=/dev/null -o ExitOnForwardFailure=yes -N -p ' + Edit8.Text + ' -L ' + Edit12.Text + ':127.0.0.1:' + Edit11.Text + ' root@' + Edit7.Text);

    S.SaveToFile(GetUserDir + '.config/mytunnel/start2.sh');

  {  //Запоминаем новые данные переменных для последующей чистки
    SERVER_IP_PREV2 := Edit7.Text;
    SERVER_PORT_PREV2 := Edit8.Text;
  }
    //Сохраняем данные Подключения - 2
    SaveConnection2;

    // killall -9 sshpass mytunnel.sh; - уже в mytunnel.service
    RunCommandASync(
      'chmod 700 ~/.config/mytunnel ~/.config/mytunnel/*.sh; chmod 600 ~/.config/mytunnel/mytunnel.conf; '
      + 'systemctl --user restart mytunnel2 && systemctl --user enable mytunnel2');

  finally
    S.Free;
  end;
end;

//Останов Соединение - 2
procedure TMainForm.Button4Click(Sender: TObject);
begin
  RunCommandASync(
    'systemctl --user stop mytunnel2.service; systemctl --user disable mytunnel2; pkill -f "ssh.*-L '
    + Edit12.Text + ':127.0.0.1:' + Edit11.Text + '"');
end;

procedure TMainForm.FormClose(Sender: TObject; var CloseAction: TCloseAction);
begin
  //Сохраняем размеры и позицию формы
  SaveSettings;
end;

procedure TMainForm.FormShow(Sender: TObject);
begin
  //Загружаем размеры и позицию формы
  LoadSettings;

  //Запоминаем рабочие данные для очистки ключей из ~/.ssh/known_hosts
  // Соединение - 1
{  SERVER_IP_PREV := Edit1.Text;
  SERVER_PORT_PREV := Edit2.Text;

  // Соединение - 2
  SERVER_IP_PREV2 := Edit7.Text;
  SERVER_PORT_PREV2 := Edit8.Text;
 }

  MainForm.Caption := Application.Title;

  HidePassBtn.Width := HidePassBtn.Height;
  HidePassBtn1.Width := HidePassBtn1.Height;

  ShellBtn.Width := ShellBtn.Height;
  ShellBtn1.Width := ShellBtn1.Height;

  TStatusTRD.Create;
end;

procedure TMainForm.HidePassBtn1Click(Sender: TObject);
begin
  if Edit10.PasswordChar = #0 then Edit10.PasswordChar := '*'
  else
    Edit10.PasswordChar := #0;
end;

end.
