; Инструкция https://jrsoftware.org/ishelp/index.php

; Всегда меняются
#define GameName "BioShock Remaster"                                          ; Название игры (путь к игре на диске)
#define GameNameDisplay "BioShock: Legacy Edition"                                        ; Отображаемое название
#define GameNameDisplaySpace "BioShock Legacy Edition"                                        ; Отображаемое название пробелы
#define GameNameDisplayDash "BioShock-Legacy-Edition"                                        ; Отображаемое название без пробелов
#define GameNameDash "BioShock-Remaster"                                                          ; Название игры без пробелов
#define GameNameEXE "BioShockHD"                                                              ; Название exe файла игры
#define GameVer "1.0.29852"                                                                     ; Версия игры
#define GameAppIdSteam "409710"                                                             ; Ид игры в стиме
; От ситуации зависит
#define AppDescription "Русификатор текста и звука"                                     ; Описание программы
#define Typ "Russificier"                                                                    ; Тип приложения
; Практически никогда не меняется
#define AppVer "3.0"                                                                        ; Версия установщика
#define Platz "C:\Users\TeMeR\Documents\GitHub"                                                    ; Место
; Константы
#define Copyright "Folk"                                                                  ; (констант)Копирайт
#define AppPublisher "Russifiers for Humans"                                              ; (констант)Название инициативы
#define AppPublisherDash "Russifiers-for-Humans"                                              ; (констант)Название инициативы
#define PublisherURL "https://steamcommunity.com/id/TeMeR55"                              ; (констант)Ссылка на автора
#define AppURL "https://github.com/" + AppPublisherDash + "/" +GameNameDash + "-" + Typ +"/releases"        ; Ссылка на руководство
; Сложные переменные  
#define Location Platz + "\" + GameNameDash + "-" + Typ                                       ; Место нахождение соурса
#define OriginalNameSetup Typ + "-" + GameNameDisplayDash                              ; Оригинальное наименование приложения (Legacy Edition)
#define AppNameAndDescript GameNameDisplay + " - " + AppDescription                                        ; Название программы и описание
#define ProductVerName AppNameAndDescript + " для версии " + GameVer                           ; Название программы для какой версии игры в системе

#define UnArcivProg "7zG.EXE"
#define FolderUnArcivProg "7z"
#define Arciv "data.zip.001"
[Setup]
; Номер приложения для его удаление лучше все время не забывать разный совать. Проверка уникальный для: BioShock Remaster | Legacy Edition Russificier
AppId={{DAA5D14B-2F27-4FF2-99C4-589D1732C4D1}
//--------------------------------------App's information and version--------------------------------------\\
; Свойства приложения
AppName={#AppNameAndDescript}                                                   
AppVersion={#AppVer}
AppVerName={#ProductVerName}
AppCopyright={#Copyright}
AppContact={#PublisherURL}
AppComments={#Typ}
AppPublisher={#AppPublisher}
AppPublisherURL={#PublisherURL}
AppSupportURL={#AppURL}
AppUpdatesURL={#AppURL}
AppReadmeFile={#AppURL}
VersionInfoCompany={#AppPublisher}
VersionInfoCopyright={#Copyright}
VersionInfoDescription={#AppDescription}
VersionInfoOriginalFileName={#OriginalNameSetup}  
VersionInfoProductName={#ProductVerName}
VersionInfoProductTextVersion={#AppVer}
VersionInfoVersion={#AppVer}     
//--------------------------------------Options--------------------------------------\\
; Если установлено значение «да», программа установки отобразит флажок «Не создавать папку в меню «Пуск»
AllowNoIcons=yes
; Имя папки в меню «Пуск»
DefaultGroupName={#AppPublisher}
; Путь по умолчанию
DefaultDirName={code:GetInstallationPath}
; Название установщика
OutputBaseFilename={#OriginalNameSetup}
; Если установлено значение «нет», отключает уведомление об "Существующей папке"
DirExistsWarning=no
; Если установлено значение «да», включает уведомление об "Не существующей папке"
EnableDirDoesntExistWarning=yes
;Если установлено значение «нет», включает страницу "Мастер приветствует"
DisableWelcomePage=no    
;Если установлено значение «нет», включает страницу "Спасибо за установку"
DisableFinishedPage=no
//--------------------------------------Compression--------------------------------------\\
; Сборка меньше 2ГБ - разбивка на части (DiskSpanning) не нужна
;DiskSpanning=true
; Размер в байтах твоего setup1.bin
;DiskSliceSize=2100000000
; Метод сжатия
Compression=lzma2/ultra64
; Если установлено значение «да»,включает сжатие в один поток(лучше сжимает, но проблем больше) 
SolidCompression=yes
LZMAUseSeparateProcess=yes
LZMADictionarySize=1048576
LZMANumFastBytes=273
//--------------------------------------Files--------------------------------------\\
; Путь к фалу Лицензии
LicenseFile={#Location}\Lic.rtf
; Путь к фалу Описание
InfoBeforeFile={#Location}\Description.rtf                      
;InfoAfterFile=infoafter.txt
; Путь к фалу Иконка
SetupIconFile={#Location}\Icon.ico
; Путь к фалу Сетап
OutputDir={#Location}\
; Путь к фалу Картинки
WizardImageFile={#Location}\Pic.bmp
; Путь к фалу Картинки
WizardSmallImageFile={#Location}\Pic.bmp

[Components]
Name: "Rus";    Description: "Русификатор"; Types: full compact
Name: "Rus\text";    Description: "текста"; Types: full compact
Name: "Rus\sound";    Description: "звука"; Types: full
Name: "Rus\sound\Comments";    Description: "комментариев разработчиков"; Types: full

[Files]
; Ресурсы (архиватор для распаковки)
Source: {#Location}\{#FolderUnArcivProg}\*;  DestDir: "{tmp}";      Flags: deleteafterinstall

; Текст - из репозитория напрямую (все файлы меньше 100МБ, разбивать не нужно)
Source: {#Location}\{#GameName}\Rus\text\*;  DestDir: "{app}"; Flags: ignoreversion recursesubdirs createallsubdirs; Components: Rus\text

; Звук - разбивные тома (по 95МБ, т.к. гитхаб не любит файлы больше 100МБ), во временную папку, удаляемые после установки
Source: {#Location}\{#GameName}\zip\sound\*;  DestDir: "{tmp}";      Flags: deleteafterinstall; Components: Rus\sound

; Звук доп - докачивается с релиза при установке (внешние файлы: размер учитывается, удаляемые после установки)
Source: "{tmp}\commentsDevs.zip.001";  DestDir: "{tmp}";  Components: Rus\sound\Comments;  Flags: external deleteafterinstall; ExternalSize: 1363148800
Source: "{tmp}\commentsDevs.zip.002";  DestDir: "{tmp}";  Components: Rus\sound\Comments;  Flags: external deleteafterinstall; ExternalSize: 1273473527

[Icons]
; Ярлык
Name: "{userprograms}\{#AppPublisher}\{#GameNameDisplaySpace}\{cm:ProgramOnTheWeb,{#ProductVerName}}"; Filename: "{#AppURL}"
; Ярлык
Name: "{userprograms}\{#AppPublisher}\{#GameNameDisplaySpace}\{cm:UninstallProgram,{#ProductVerName}}"; Filename: "{uninstallexe}"

[Run]
; Распаковка звука из томов (тома лежат в {tmp}, после установки удаляются)
Filename: "{tmp}\{#UnArcivProg}"; Parameters: "x {tmp}\sound.7z.001  -y -o""{app}\""";        Components: Rus\sound; 
; Распаковка докачанного звука доп
Filename: "{tmp}\{#UnArcivProg}"; Parameters: "x {tmp}\commentsDevs.zip.001  -y -o""{app}\""";        Components: Rus\sound\Comments; 

[UninstallDelete]
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\attractMovie.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\HarvestedGatherers.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\PlaneSequence.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\PlasmidBefriendBigDaddyTraining.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\PlasmidCryoShardTraining.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\PlasmidDecoyTraining.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\PlasmidElectroBoltTraining.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\PlasmidEnrageTraining.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\PlasmidIncinerateTraining.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\PlasmidInsectSwarmTraining.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\PlasmidSecurityBeaconTraining.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\PlasmidSonicBoomTraining.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\PlasmidTelekinesisTraining.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\PlasmidVortexTrapTraining.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\SavedGatherers.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\WouldYouKindly.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\WouldYouKindly4x3.bik"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\0-Lighthouse_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\1-Medical_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\1-Welcome_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\2-Fisheries_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\2-SubBay_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\3-Arcadia_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\3-Market_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\4-Recreation_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\5-Hephaestus_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\5-Ryan_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\6-Resi_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\6-Slums_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\7-BossFight_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\7-Gauntlet_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\7-Science_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\Autoplay_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\ChallengeRoomCombat_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\ChallengeRoomDecoy_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\ChallengeRoomElectric_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Maps\museum_int.bsm"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Sounds_Windows\streams_0_audio.fsb"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Sounds_Windows\streams_1_audio.fsb"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Sounds_Windows\streams_2_audio.fsb"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Sounds_Windows\streams_3_audio.fsb"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Sounds_Windows\streams_4_audio.fsb"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Sounds_Windows\streams_5_audio.fsb"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Sounds_Windows\streams_6_audio.fsb"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Sounds_Windows\streams_7_audio.fsb"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Sounds_Windows\streams_99_audio.fsb"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\Sounds_Windows\streams_aivo_audio.fsb"; Components: Rus\sound
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\DC_1-Medical.bik"; Components: Rus\sound\Comments
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\DC_1-Welcome.bik"; Components: Rus\sound\Comments
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\DC_2-Fisheries.bik"; Components: Rus\sound\Comments
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\DC_3-Market.bik"; Components: Rus\sound\Comments
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\DC_4-Recreation.bik"; Components: Rus\sound\Comments
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\DC_5-Hephaestus.bik"; Components: Rus\sound\Comments
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\DC_5-Ryan.bik"; Components: Rus\sound\Comments
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\DC_6-Slums.bik"; Components: Rus\sound\Comments
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\DC_7-Gauntlet.bik"; Components: Rus\sound\Comments
Type: files; Name: "{app}\ContentBaked\pc\BinkMovies\DC_7-Science.bik"; Components: Rus\sound\Comments

[Code]
var
  InstallationPath: string;

function GetInstallationPath(Param: string): string;
    
begin
  { Обнаруженный путь кэшируется, так как он вызывается несколько раз }
  
  if InstallationPath = '' then
  begin
    if RegQueryStringValue(
         HKLM64, 'SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall\Steam App {#GameAppIdSteam}',
         'InstallLocation', InstallationPath) then
    begin
      Log('Detected Steam installation: ' + InstallationPath);
    end
      else
    begin
      if IsWin64 then InstallationPath := ExpandConstant('{commonpf64}')
      else InstallationPath := ExpandConstant('{commonpf32}');
      InstallationPath:=InstallationPath +'/{#GameName}';
      Log('No installation detected, using the default path: ' + InstallationPath);
    end;
  end;
  Result := InstallationPath;
end;

//Downloader (докачивается только звук доп, текст и звук уже внутри сетапа)
var
  DownloadPage: TDownloadWizardPage;

function OnDownloadProgress(const Url, FileName: String; const Progress, ProgressMax: Int64): Boolean;
begin
  if Progress = ProgressMax then
    Log(Format('Successfully downloaded file to {tmp}: %s', [FileName]));
  Result := True;
end;

procedure InitializeWizard;
begin
  DownloadPage := CreateDownloadPage('Загрузка комментариев разработчиков', 'Видео с русской озвучкой комментариев (~2.5 ГБ, 2 файла(commentsDevs.zip.001-002)). После загрузки — проверка SHA256.', @OnDownloadProgress);
end;
function OfflineDir: String;
begin
  Result := ExtractFilePath(ExpandConstant('{srcexe}'));
end;

function CheckOffline(const FileName, ExpectedHash: String): Boolean;
var P: String;
begin
  P := OfflineDir + FileName;
  if not FileExists(P) then begin
    Log('Offline file not found: ' + P);
    Result := False;
  end else begin
    Result := CompareText(GetSha256OfFile(P), ExpectedHash) = 0;
    if Result then Log('Offline file found and verified: ' + P)
    else Log('Offline file present but hash mismatch: ' + P);
  end;
end;

function NextButtonClick(CurPageID: Integer): Boolean;
var
  NeedDownload: Boolean;
begin
  if CurPageID = wpReady then begin
    DownloadPage.Clear;// sha256 томов
    NeedDownload := False;
    if IsComponentSelected('Rus\sound\Comments') then begin
      if (FileExists(OfflineDir + 'commentsDevs.zip.001')) and (FileExists(OfflineDir + 'commentsDevs.zip.002')) then begin
        // офлайн-режим: тома рядом с установщиком; сначала предупреждаем о долгой фазе (SHA256 + копирование ~2.6 ГБ)
        SuppressibleMsgBox('Рядом с установщиком найдены локальные файлы комментариев разработчиков (~2.6 ГБ). Сейчас они будут проверены по SHA256 и скопированы - это может занять от нескольких секунд до пары минут, установщик не завис. Нажмите ОК, чтобы продолжить.', mbInformation, MB_OK, IDOK);
        if CheckOffline('commentsDevs.zip.001', '20c20025fbfd101b0df528c01566fdb03c1c6219cd6ae77f78e882e24adbc48a')
           and CheckOffline('commentsDevs.zip.002', 'fd959fad4dcedc0fcfdc0db4588827e44a0cdc486765ff6db031cb142ac42bfc') then begin
          FileCopy(OfflineDir + 'commentsDevs.zip.001', ExpandConstant('{tmp}\commentsDevs.zip.001'), False);
          FileCopy(OfflineDir + 'commentsDevs.zip.002', ExpandConstant('{tmp}\commentsDevs.zip.002'), False);
          Log('Using local files placed next to the installer.');
        end else begin
          NeedDownload := True;
          DownloadPage.Add('https://github.com/Russifiers-for-Humans/BioShock-Remaster-Russificier/releases/download/Final/commentsDevs.zip.001', 'commentsDevs.zip.001', '20c20025fbfd101b0df528c01566fdb03c1c6219cd6ae77f78e882e24adbc48a');
          DownloadPage.Add('https://github.com/Russifiers-for-Humans/BioShock-Remaster-Russificier/releases/download/Final/commentsDevs.zip.002', 'commentsDevs.zip.002', 'fd959fad4dcedc0fcfdc0db4588827e44a0cdc486765ff6db031cb142ac42bfc');
        end;
      end else begin
        NeedDownload := True;
        DownloadPage.Add('https://github.com/Russifiers-for-Humans/BioShock-Remaster-Russificier/releases/download/Final/commentsDevs.zip.001', 'commentsDevs.zip.001', '20c20025fbfd101b0df528c01566fdb03c1c6219cd6ae77f78e882e24adbc48a');
        DownloadPage.Add('https://github.com/Russifiers-for-Humans/BioShock-Remaster-Russificier/releases/download/Final/commentsDevs.zip.002', 'commentsDevs.zip.002', 'fd959fad4dcedc0fcfdc0db4588827e44a0cdc486765ff6db031cb142ac42bfc');
      end;
    end;
    if NeedDownload then begin
      DownloadPage.Show;
      try
        try
          DownloadPage.Download; // This downloads the files to {tmp}
          Result := True;
        except
          if DownloadPage.AbortedByUser then
            Log('Aborted by user.')
          else
            SuppressibleMsgBox(AddPeriod(GetExceptionMessage), mbCriticalError, MB_OK, IDOK);
          Result := False;
        end;
      finally
        DownloadPage.Hide;
      end;
    end else
      Result := True;
  end else
    Result := True;
end;

procedure CurUninstallStepChanged(CurUninstallStep: TUninstallStep);
begin
  if CurUninstallStep = usPostUninstall then begin
    MsgBox('Деинсталляция русификатора завершена. Оригинальные файлы игры, перезаписанные переводом, при удалении не восстанавливаются. Рекомендуем проверить целостность файлов игры в Steam: BioShock Remastered -> Свойства -> Установленные файлы -> «Проверить целостность файлов игры», чтобы восстановить оригиналы.', mbInformation, MB_OK);
  end;
end;

[Languages]
Name: "russian"; MessagesFile: "compiler:Languages\Russian.isl";