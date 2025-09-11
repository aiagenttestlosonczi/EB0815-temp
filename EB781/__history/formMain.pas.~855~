{/////////////////////////////////////////
Módosítási napló:
https://docs.google.com/spreadsheets/d/1rKpNWaT2J9okkOLP5wvPKX0IrhBmRxCa66mGF0GWEAw/edit?gid=0#gid=0
////////////////////////////////////////////}
{
2024.11.20. EB0749 >> EB078100 +Hökomp
2024.01.27. EB0747 >> EB0749
2023.12.05. EB0655 >>PPM EB0747
}


//{$Define Watchdog}      ifdef
{$Define PLC_van}

{$define HUMessage}
{$OPTIMIZATION OFF}
{$H-}
//!!!!????{$IOChecks Off} //vagy {$I-}nincs exeption IOResut-ot kell lekérdezni pl: if IOResut


unit formMain;

interface

uses
  Windows, Messages, SysUtils, Graphics, Controls, Forms, Dialogs, StdCtrls,
  ComCtrls, ExtCtrls, Grids, BaseGrid, AdvGrid, Gauges, Menus, Buttons, Mask,
  inifiles, Classes, StrUtils, VaClasses, VaComm, ShellApi, ImgList, DB, DBGrids,
  IdBaseComponent, IdComponent, IdRawBase, IdRawClient, IdIcmpClient, VrControls,
  VrThreads, ADODB, ccedlink, VrBlinkLed, MyAccess, MemDS, MemData,   //DBAccess,
  DBCtrls, AdvTouchKeyboard, CRGrid, DBAccess, jpeg, AdvPageControl, AdvGroupBox,
  AdvPanel, formula, IniLang2, pngimage, ValEdit, AdvToolBtn, // KeyPanel,
  ColorButton, FOGUnit, CommonTypes, Generics.Collections, csvHandler, // unit5,
  ZipForge, DateUtils,IP_StrHandler,
  //CryptingIni,
  TWCam, AdvDateTimePicker, AdvEdit;

  //,Registry
  //;  //FOcas miatt

type
  TCalResults = packed record
    calib: boolean;
    min: boolean;
    max: boolean;
    status: string;
  end;

//LPMSys record
type
  LPMSysRec = packed record
    Mentve: boolean;
    idopont: string[20];
    code: string[20];
    ok: integer;
    Gep: string[10];
    x1: string[8];
    x2: string[8];
    Mx: array[1..60] of string[8];   //30 ????
    EOR: string[4];
  //EOR:array[1..4] of AnsiChar;
  end;

//LVDT type
type
  RX_puffer = packed record
    Echo: array[0..3] of ansiCHAR;
    LVDT: array[1..100] of integer;
  end;

//type
//  TStringArray = array of string;

type
  Robot_puffer = packed record
    CMD: array[0..1] of ansiCHAR;
    RIO: UINT64;
  end;

type
  PLC_puffer = packed record
    CMD: ansiCHAR;    //s, r, w,
    OutBits: Word;
    sum: ansiCHAR;   //s, r, w,
  end;

type
  Press_puffer = packed record
    A5: byte;
    AA: byte;
    PS: array[1..20] of smallint;
  end;

type
  AirG_puffer = packed record
    A5: byte;
    LATC: byte;
    Status: word;
    PSetPoint: smallint;
    PWM: smallint;
    PError: smallint;
    PS: array[1..30] of smallint;
  end;


type
  PLCRX_puffer = packed record
    A5: byte;                        //1.  1
    Input: Uint32;                   //2.  4  5
    ANA: array[1..6] of UInt16;     //5.  12 17
    M1Status: byte;                   //17. 1  18
    M1Pos: UInt16;                    //18. 2  20
    M2Status: byte;                    //20. 1  21
    M2Pos: UInt16;                     //22. 2  22
    Output: UInt16;                    //24. 2  24    //Old PLC
    dummy: array[1..6] of Byte;       //26.--32
    OutputV2: UInt16;                  //33. 2        //New PLC
    szemet: array[1..100] of Byte;

  end;


// Fanuc FOCAS types
type
  TODBM = record
    datano: SmallInt;   //' variable number
    dummy: SmallInt;   //' dummy
    mcr_val: Integer;    //' macro variable
    dec_val: SmallInt;   //' decimal point
  end;

  TIODBMR_data = record
    mcr_val: Integer; //' macro variable
    dec_val: SmallInt;   //' decimal point
  end;

  TODBMVINF = record
    use_no1: SmallInt;
    use_no2: SmallInt;
  end;
//************************************************************

type
  TfrmMain = class(TForm)
    PageControl1: TAdvPageControl;
    Tabbelep: TAdvTabSheet;
    Tabservice: TAdvTabSheet;
    Tabsensor: TAdvTabSheet;
    LVDTTabla: TAdvStringGrid;
    Tabmeres: TAdvTabSheet;
    mentes1: TSaveDialog;
    Button5: TButton;
    TabBeall: TAdvTabSheet;
    D_tabla: TAdvStringGrid;
    TabAtall: TAdvTabSheet;
    Timer3: TTimer;
    CheckBox5: TCheckBox;
    Button37: TButton;
    S_beall: TAdvStringGrid;
    Button24: TButton;
    Button18: TButton;
    Button29: TButton;
    SaveDialog1: TSaveDialog;
    IdIcmpClient1: TIdIcmpClient;
    VrTimer1: TVrTimer;
    ADOConn: TADOConnection;
    Query: TADOQuery;
    DataSource: TDataSource;
    SR600: TVaComm;
    GroupBox9: TAdvGroupBox;
    btnLevegoBE: TButton;
    btnLevegoKI: TButton;
    btnDarabKI: TButton;
    btnDarabBE: TButton;
    btnCsucsZar: TButton;
    btnCsucsNyit: TButton;
    btnLetolasBE: TButton;
    btnHosszElhuzasBE: TButton;
    btnLetolasKI: TButton;
    btnHosszElhuzasKi: TButton;
    btnReSetAll: TButton;
    btnFFBE: TButton;
    btnFFKI: TButton;
    lblFF: TLabel;
    JogCombo: TColumnComboEditLink;
 //   Label28: TLabel;
    GroupBox10: TAdvGroupBox;
    Button12: TButton;
    GroupBoxPLC: TAdvGroupBox;
    lblPLCSt: TLabel;
    LabelDevName: TLabel;
    EditDevName: TEdit;
    lblCOM1: TLabel;
    ButtonClosePLC: TButton;
    ButtonOpenPLC: TButton;
    GroupBoxLVDT: TAdvGroupBox;
    Label15: TLabel;
    Label71: TLabel;
    Label74: TLabel;
    Label75: TLabel;
    LVDTDevName: TEdit;
    Button28: TButton;
    btnOpenLVDT: TButton;
    TX_Timer: TVrTimer;
    OpenDialog3: TOpenDialog;
    OpenDialog2: TOpenDialog;
    PageControl2: TAdvPageControl;
    TabSheet1: TAdvTabSheet;
    TabSheet2: TAdvTabSheet;
    GroupBox2: TAdvGroupBox;
    Label19: TLabel;
    Label22: TLabel;
    rajzszam: TComboBox;
    HNSOperacio: TEdit;
    GroupBox3: TAdvGroupBox;
    Label20: TLabel;
    Label62: TLabel;
    Label65: TLabel;
    Label79: TLabel;
    Label82: TLabel;
    KodkezelesVan: TCheckBox;
    MatrixVanBox: TCheckBox;
    EtalonEll: TCheckBox;
    MatrixTimer: TCheckBox;
    KodHossz: TEdit;
    KodVeg: TEdit;
    NegyTizedes: TCheckBox;
    SzFelugyelet: TCheckBox;
    Svillog: TCheckBox;
    Kalibgyak: TEdit;
    SQLIdoGroup: TAdvGroupBox;
    SQLSt: TLabel;
    lblSQLTime: TLabel;
    Label59: TLabel;
    Label60: TLabel;
    Label61: TLabel;
    LblSystemTime: TLabel;
    Label63: TLabel;
    LblPCTime: TLabel;
    EditSQLTime: TEdit;
    Button51: TButton;
    Button52: TButton;
    Button53: TButton;
    SQLEng: TCheckBox;
    GroupBox6: TAdvGroupBox;
    Ment2: TEdit;
    Button33: TButton;
    Ment4: TEdit;
    Ment3: TEdit;
    MNaplo2: TCheckBox;
    MNaplo4: TCheckBox;
    MNaplo3: TCheckBox;
    MyCommand1: TMyCommand;
    DSAudi1: TMyDataSource;
    PLCComm: TVaComm;
    LVDTComm: TVaComm;
    AudiConnection: TMyConnection;
    AudiLog1: TMyQuery;
    LConn: TLabel;
    GroupBox18: TAdvGroupBox;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Label45: TLabel;
    Label46: TLabel;
    Label39: TLabel;
    HostEdit: TEdit;
    UserEdit: TEdit;
    PasswordEdit: TEdit;
    DatabaseEdit: TEdit;
    btnDatabaseSave: TButton;
    CTOut: TEdit;
    BtnTablaOP1: TButton;
    MySQL_Eng: TCheckBox;
    Button38: TButton;
    Button40: TButton;
    NaploTablaedit_OP1: TEdit;
    grAktTabla: TAdvGroupBox;
    Button41: TButton;
    t_CRDBGrid: TCRDBGrid;
    Button42: TButton;
    DBNavigator2: TDBNavigator;
    Button44: TButton;
    Label37: TLabel;
    NaploTablaedit_OP2: TEdit;
    BtnTablaOP2: TButton;
    Label38: TLabel;
    NaploTablaedit_OP3: TEdit;
    BtnTablaOP3: TButton;
    GroupBoxRobot: TAdvGroupBox;
    Label77: TLabel;
    Label78: TLabel;
    RobotDevName: TEdit;
    Button2: TButton;
    Button20: TButton;
    AutoRestart: TCheckBox;
    RobotComm: TVaComm;
    DCM_teszt: TEdit;
    Label40: TLabel;
    PortList: TListBox;
    grpDMC: TAdvGroupBox;
    Label49: TLabel;
    Label50: TLabel;
    DCMDevName: TEdit;
    Button6: TButton;
    Button7: TButton;
    ButtonCMD: TButton;
    Label27: TLabel;
    NaploLIMIT: TEdit;
    Label6: TLabel;
    EtalonID: TEdit;
    cbForbidStartWithoutWp: TCheckBox;
    HNSSor: TEdit;
    Label2: TLabel;
    Label18: TLabel;
    HNSGep1: TEdit;
    CsakAjtoZarva: TCheckBox;
    btnMotorBE: TButton;
    btnMotorKI: TButton;
    lblIndexHiba: TLabel;
    Kbd_Panel: TPanel;
    edt: TLabel;
    TouchEn: TCheckBox;
    WatchDog: TCheckBox;
    Robotengedelyezve: TCheckBox;
    GroupBoxMitutoyo: TAdvGroupBox;
    Label21: TLabel;
    Label23: TLabel;
    SJ220DevName: TEdit;
    Button4: TButton;
    Button10: TButton;
    Label24: TLabel;
    SJ220VanBox: TCheckBox;
    btnSJ220Start: TButton;
    lblRa: TLabel;
    lblRq: TLabel;
    lblRz: TLabel;
    lblSJStatus: TLabel;
    AlsoMintaEllenorzes: TCheckBox;
    ValMinGyak: TEdit;
    Label30: TLabel;
    ValMaxGyak: TEdit;
    Label35: TLabel;
    Label36: TLabel;
    HNSGep2: TEdit;
    btnClValMin: TButton;
    btnClValMax: TButton;
    Label76: TLabel;
    VilagitasVan: TCheckBox;
    Vilagitas: TCheckBox;
    GroupBox8: TAdvGroupBox;
    Label48: TLabel;
    ValMinID: TEdit;
    Label51: TLabel;
    ValMaxID: TEdit;
    Button19: TButton;
    Button21: TButton;
    Button22: TButton;
    DMC2: TLabel;
    MintakerekPozicio: TCheckBox;
    Selejttab: TAdvTabSheet;
    SPanel: TPanel;
    Button72: TButton;
    Button74: TButton;
    Button75: TButton;
    Edit5: TEdit;
    STabla: TAdvStringGrid;
    lblMKerekSt: TLabel;
    lblHomlokSt: TLabel;
    ImageP1: TImage;
    Label52: TLabel;
    CommNaplo: TCheckBox;
    OperatorKalibNull: TCheckBox;
    MituParamPanel: TAdvGroupBox;
    ErdessegGyak1: TEdit;
    btnClErdesseg1: TButton;
    ErdessegGyak2: TEdit;
    btnClErdesseg2: TButton;
    Label55: TLabel;
    Label56: TLabel;
    Inc_db: TButton;
    chkLog: TCheckBox;
    Memo1: TMemo;
    NincsFogutes: TCheckBox;
    MQB2020: TCheckBox;
    NincsZegerFigyeles: TCheckBox;
    edtNum: TEdit;
    TouchKey: TAdvTouchKeyboard;
    etabla: TAdvStringGrid;
    imScope: TImage;
    pnl_Meas_MsgPanel: TPanel;
    lblUzenet: TLabel;
    pnl_Meas_SidePanel: TAdvPanel;
    btnRobotKi: TAdvToolButton;
    btnRobotBe: TAdvToolButton;
    btnStart: TAdvToolButton;
    Image4: TImage;
    btnStop: TAdvToolButton;
    Etalong: TAdvGroupBox;
    Micropag: TAdvPageControl;
 //   Tabla: TAdvGroupBox;
    MernokBox: TAdvGroupBox;
    cbEditMeretNev: TCheckBox;
    MindenMeret: TCheckBox;
    TablaSzerk: TCheckBox;
    Szerviz: TAdvTabSheet;
    Panel3: TPanel;
    Label25: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    k_S: TLabel;
    Label7: TLabel;
    M_S: TLabel;
    PneuTime: TLabel;
    Label9: TLabel;
    CheckBox1: TCheckBox;
    CheckBox2: TCheckBox;
    CheckBox3: TCheckBox;
    cbSensor: TComboBox;
    E_szerk: TAdvGroupBox;
    btnSorTorles: TButton;
    btnSorBeszuras: TButton;
    Edit4: TEdit;
    Edit1: TEdit;
    prbMX: TCheckBox;
    S_aut_um: TCheckBox;
    Button26: TButton;
    Szerviz2: TAdvTabSheet;
    Label11: TLabel;
    Label53: TLabel;
    Label54: TLabel;
    pnl_Meas_HdrPanel: TPanel;
    lblUnitSTATIC: TLabel;
    lblPN: TLabel;
    lblKalib: TLabel;
    lblRszSTATIC: TLabel;
    lblCNC: TLabel;
    lblCncSTATIC: TLabel;
    lblDolgozoSTATIC: TLabel;
    lblDolgozo: TLabel;
    lblDmcSTATIC: TLabel;
    lblDMC: TLabel;
    pnl_Meas_BottomPanel: TAdvPanel;
    Image3: TImage;
    SJ220: TVaComm;
    edtUser: TEdit;
    edtPW: TEdit;
    StatusPanel: TPanel;
    PLCPanel: TPanel;
    LVDTPanel: TPanel;
    RobotPanel: TPanel;
    DMCPanel: TPanel;
    SJ220Panel: TPanel;
    LPMPanel: TPanel;
    PathPanel: TPanel;
    St2Panel: TPanel;
    KapcsNOK: TImage;
    KapcsOK: TImage;
    UzemPanel: TPanel;
    RobotImages: TImageList;
    pl_Top: TPanel;
    lblTitle: TLabel;
    btnExit: TAdvToolButton;
    btnNormal: TAdvToolButton;
    btnMinimize: TAdvToolButton;
    btnMaxim: TAdvToolButton;
    Image1: TImage;
    NyomasPanel: TPanel;
    NyomasGroup: TAdvGroupBox;
    Label16: TLabel;
    lblPressCOM: TLabel;
    lblPressSt: TLabel;
    PModulDevName: TEdit;
    btnCloseNyomas: TButton;
    btnOpenNyomas: TButton;
    PressComm: TVaComm;
    PModulVan: TCheckBox;
    NyomasTabla: TAdvStringGrid;
    cbPTabla: TCheckBox;
    cbOffsetNull: TCheckBox;
    NyomasSzenzorGroup: TAdvGroupBox;
    LVDTSzenzorModul: TAdvGroupBox;
    AirgageModulGroup: TAdvGroupBox;
    MeretSeged: TAdvGroupBox;
    AirgGroup: TAdvGroupBox;
    lblAirgageSt: TLabel;
    Label17: TLabel;
    Label28: TLabel;
    lblAirgageComm: TLabel;
    AirgageDevName: TEdit;
    btnCloseAirgage: TButton;
    btnOpenAirgage: TButton;
    AirgageComm: TVaComm;
    AirgagePanel: TPanel;
    AirGModulVan: TCheckBox;
    ValveST: TLabel;
    btn_ValveON: TButton;
    btn_ValveOFF: TButton;
    AirGTabla: TAdvStringGrid;
    AirST: TLabel;
    nagyito1: TCheckBox;
    Button1: TButton;
    cbAirgage: TCheckBox;
    btnAirgOffsetNull: TButton;
    btnEtalonNull: TButton;
    cbMeret: TCheckBox;
    Panel1: TPanel;
    PanelP2: TPanel;
    Panel4: TPanel;
    btnTablaMent: TPanel;
    btnSavePLCIO: TPanel;
    btnInsertRow: TPanel;
    PRGVerzio: TLabel;
    btnSelejtTorles: TPanel;
    DolgMentes: TPanel;
    btnDolgTorles: TPanel;
    Panel6: TPanel;
    btnFormula: TButton;
    Button8: TButton;
    Button9: TButton;
    sgTeszt: TStringGrid;
    btnCopyEtalon: TButton;
    Panel7: TPanel;
    Panel8: TPanel;
    Label14: TLabel;
    EditNewDraw: TEdit;
    btnNewDrw: TPanel;
    SelSPV: TRadioGroup;
    btnCopyRz: TButton;
    Label1: TLabel;
    btnKalibralasPrb: TButton;
    MLang_1: TAdvTabSheet;
    memoINI: TMemo;
    btnSaveCur: TButton;
    btnLoadCur: TButton;
    btnHU: TButton;
    btnEN: TButton;
    btnGE: TButton;
    btnSave2: TButton;
    Label12: TLabel;
    lblIniLength: TLabel;
    PanelWait: TPanel;
    imgHU: TImage;
    imgUS: TImage;
    imgDE: TImage;
    Button3: TButton;
    Button11: TButton;
    imgSP: TImage;
    btnSP: TButton;
    lbl1: TLabel;
    LangCombo: TColumnComboEditLink;
    btnFillLng: TButton;
    btn1: TButton;
    MSG_Panel: TPanel;
    MSGCaption: TLabel;
    MSGIMG: TImage;
    MSGUzenet: TLabel;
    Panel5: TPanel;
    Button13: TButton;
    Button23: TButton;
    btnBelep: TColorButton;
    BtnKilep: TColorButton;
    btnUser: TImage;
    MSG_No: TColorButton;
    MSG_Cancel: TColorButton;
    MSG_Yes: TColorButton;
    MSG_Ok: TColorButton;
    btnKalibralas: TColorButton;
    btnKalibNull: TColorButton;
    Button25: TButton;
    btnRefMSS: TButton;
    Button30: TButton;
    Button31: TButton;
    pnLNG: TPanel;
    cbSetMultilang: TCheckBox;
    cbAutLNG: TCheckBox;
    btnAutKalib: TButton;
    KalNull: TButton;
    btnReCalc: TButton;
    btnRndM: TButton;
    pnl_Meas_TestPanel: TPanel;
    RefDLG: TButton;
    RefDLG2: TButton;
    DevMode: TCheckBox;
    PLC_IN1_PNP: TCheckBox;
    PLC_IN13_PNP: TCheckBox;
    Memo2: TMemo;
    Button27: TButton;
    Button32: TButton;
    OEMSetup: TAdvTabSheet;
    AdvGroupBox1: TAdvGroupBox;
    MotorSpeed: TEdit;
    Label31: TLabel;
    cbFormula: TCheckBox;
    Button35: TButton;
    KseqEdit: TEdit;
    KTest_Ok: TCheckBox;
    dmcTest: TEdit;
    cbPtoum_Sqrtfv: TCheckBox;
    cbRobotSTOP: TCheckBox;
    FOG1SetupTab: TAdvTabSheet;
    FOG1: TFOG21;
    grpFOG1COM: TAdvGroupBox;
    Label34: TLabel;
    Label47: TLabel;
    Fog1DevName: TEdit;
    btnCloseFOG1: TButton;
    btnOpenFOG1: TButton;
    cbFOGSen1: TCheckBox;
    Label32: TLabel;
    gpMPar: TGroupBox;
    edtMeterKey: TValueListEditor;
    btnSaveKey: TButton;
    btnLoadKey: TButton;
    FOGPanel: TPanel;
    cbRobotStopLathato: TCheckBox;
    Button34: TButton;
    Panel11: TPanel;
    cb3149: TCheckBox;
    cbElhuzas: TCheckBox;
    ErdessegGroup: TAdvGroupBox;
    cbKitolas: TCheckBox;
    FOG2SetupTab: TAdvTabSheet;
    grpFOG2COM: TAdvGroupBox;
    Label33: TLabel;
    Label41: TLabel;
    Fog2DevName: TEdit;
    btnCloseFOG2: TButton;
    btnOpenFOG2: TButton;
    FOG2: TFOG21;
    DevelopBox: TPanel;
    grpJRKMotor: TAdvGroupBox;
    Label57: TLabel;
    Label58: TLabel;
    JRKDevName: TEdit;
    Button36: TButton;
    Button39: TButton;
    JRKComm: TVaComm;
    ServiceControll: TAdvPageControl;
    ControllPage1: TAdvTabSheet;
    ControllPage2: TAdvTabSheet;
    Button43: TButton;
    Button45: TButton;
    DMC3: TLabel;
    Button46: TButton;
    Button47: TButton;
    cbContMes: TCheckBox;
    Button48: TButton;
    TCMD: TEdit;
    cbAutostart: TCheckBox;
    btnLocalLog: TButton;
    btnPTablaMentes: TButton;

    Button49: TButton;
    Label66: TLabel;
    btnUserHelp: TButton;
    TOTMAN: TCheckBox;
    cbService: TCheckBox;
    KalibgyakPerc: TEdit;
    cbKPerc: TCheckBox;
    cbKeziKod: TCheckBox;
    Label67: TLabel;
    HNSGep3: TEdit;
    Label68: TLabel;
    ErdessegGyak3: TEdit;
    btnClErdesseg3: TButton;
    PopupMenu1: TPopupMenu;
    EtalonPanel: TAdvGroupBox;
    EtalonDiagram: TImage;
    btnEtalonDig: TColorButton;
    cbEtalonDiagram: TCheckBox;
    EPanel: TPanel;
    cbRobotRun: TCheckBox;
    Button57: TButton;
    DMCKell: TCheckBox;
    Label69: TLabel;
    Button58: TButton;
    Button59: TButton;
    cbKodtrim: TCheckBox;
    edtKodStart: TEdit;
    edtKodHossz: TEdit;
    Label70: TLabel;
    Label72: TLabel;
    Label73: TLabel;
    edtMCnt: TEdit;
    FelsoMintaEllenorzes: TCheckBox;
    ValidalasIsmetles: TCheckBox;
    cbTKomp: TCheckBox;
    HKbox: TGroupBox;
    Label80: TLabel;
    edtEtalonC: TMaskEdit;
    edtDarabC: TMaskEdit;
    edtHKAlfa: TMaskEdit;
    LTHSnrPanel: TGroupBox;
    edtManCode: TEdit;
    Label86: TLabel;
    LTH_regi_kod: TEdit;
    LTH_uj_kod: TEdit;
    Label89: TLabel;
    KodcsereBox: TAdvGroupBox;
    KodMAsk: TEdit;
    edtTestKod: TEdit;
    cbDebug: TCheckBox;
    cbDebug2sec: TCheckBox;
    Button60: TButton;
    cbSStep: TCheckBox;
    btnStep: TButton;
    M_S2: TLabel;
    edtMSeq: TEdit;
    btnSetMseq: TButton;
    lblSenzorTest: TLabel;
    cbFelfekves: TCheckBox;
    Label81: TLabel;
    TempMeterGroup: TAdvGroupBox;
    Label83: TLabel;
    Label84: TLabel;
    lblStTMP: TLabel;
    TMPDevName: TEdit;
    btnCloseTMP: TButton;
    btnOpenTMP: TButton;
    TMPComm: TVaComm;
    TempPanel: TPanel;
    Button62: TButton;
    Button63: TButton;
    TMPEnabled: TCheckBox;
    Label85: TLabel;
    edtSensorPullLimit: TEdit;
    btnSLoad: TButton;
    cbCont1min: TCheckBox;
    cbTWCam: TCheckBox;
    Label88: TLabel;
    HNSGep4: TEdit;
    Label90: TLabel;
    NaploTablaedit_OP4: TEdit;
    BtnTablaOP4: TButton;
    cbTempDelay: TCheckBox;
    TempDelay: TEdit;
    Label91: TLabel;
    Button64: TButton;
    lblStopSeq: TLabel;
    lblFErr: TLabel;
    AirSupplyPanel: TPanel;
    Button65: TButton;
    Button66: TButton;
    PLCOUTTab: TAdvTabSheet;
    cbPLCDirect: TCheckBox;
    POUTGrid: TAdvStringGrid;
    cbEditPLC: TCheckBox;
    btnPLCMentes: TButton;
    TMPLogOnly: TCheckBox;
    cbRefDimTable: TCheckBox;
    Dimensions: TMyQuery;
    AdvGroupBox2: TAdvGroupBox;
    Label29: TLabel;
    Label87: TLabel;
    Label8: TLabel;
    label93: TLabel;
    btnIOPanel: TButton;
    CRelative: TCheckBox;
    Panel9: TPanel;
    TCurrent: TLabel;
    Panel12: TPanel;
    lblTMPTemp: TLabel;
    Panel10: TPanel;
    TPressure: TLabel;
    Panel13: TPanel;
    lblMotorCnt: TLabel;
    D18Merve: TLabel;
    MotorSpeed2: TEdit;
    btnLicence: TButton;
    CopyRight: TLabel;
    KulsoMeretTimer: TCheckBox;
    ChmCalculator: TCheckBox;
    m_calculator: TAdvGroupBox;
    lblMsetSD: TLabel;
    Label94: TLabel;
    lblMset_m: TLabel;
    lblMsetSen: TLabel;
    btnSet_m: TColorButton;
    btnRef: TColorButton;
    btnRefPlus: TColorButton;
    edtHezagolo: TEdit;
    edtKMeretErvenyes: TEdit;
    grpLPMSysMezo: TGroupBox;
    btnInit: TButton;
    btnSave: TButton;
    btnLoad: TButton;
    MValue: TValueListEditor;
    cbTEMPGyak: TCheckBox;
    edtTEMPGyak: TEdit;
    btnTEMPGyakClr: TButton;
    cbRszTabla: TCheckBox;
    cbLpmsysAtServiceMeas: TCheckBox;
    cbCheckTempSenPos: TCheckBox;
    cbExtMeasUsed: TCheckBox;
    edtExtMeasSenNr: TEdit;
    timerTest: TTimer;                 //PM-25-0021
    cbAutoLogout: TCheckBox;           //PM-25-0021
    tpLogOut: TAdvDateTimePicker;      //PM-25-0021
    lbLogOutTimes: TListBox;           //PM-25-0021
    btnAddLogOutTime: TColorButton;    //PM-25-0021
    btnRemLogOutTime: TColorButton;
    btnStockCleanOn: TButton;
    btnStockCleanOFF: TButton;
    btnCodeRead: TAdvToolButton;
    btnMotorToNextPos: TButton;
    cbEmCounting: TCheckBox;
    edtEmCount: TEdit;
    btnRCalibStart: TAdvToolButton;
    cbTempSensorAvailable: TCheckBox;
    tmrRotationTimer: TVrTimer;
    btnNextStep: TButton;
    pnl_Meas_btns: TAdvPanel;
    checkBoxok: TAdvTabSheet;
    edtBr: TEdit;
    edtSnr: TEdit;
    btnMxPause: TButton;
    btnTESZT: TButton;
    rgMeasUntil: TRadioGroup;
    lblSTDateFormat: TLabel;
    lblSTDTimeFormat: TLabel;
    lblSTDecimalMark: TLabel;
    cbDateFormat: TComboBox;
    cbTimeFormat: TComboBox;
    cbDecimalMark: TComboBox;
    btnDeleteRow: TPanel;
    pnlUpdateHeaderInOutFile: TPanel;
    cbSeparateManAndAuto: TCheckBox;
    cbFileNameWithDate: TCheckBox;
    cbFileNameWithOperation: TCheckBox;
    rgPlacePnIn: TRadioGroup;
    btnSaveRes: TButton;                             //PM-25-0024

    procedure FormCreate(Sender: TObject);
    //Metrix
    procedure LoadFonts;
    procedure RemoveFonts;

    procedure E_Betolt(Sender: TObject);

    procedure OpenPLCClick(Sender: TObject);
    procedure ButtonClosePLCClick(Sender: TObject);

    procedure LVDTTablaDblClickCell(Sender: TObject; ARow, ACol: Integer);

    procedure PLC_Proc(Sender: TObject);
    function isWpInMachine(): Boolean;      //PM-25-0030
    procedure resetAllRobotOutputs(); //PM-25-0030
    procedure FFCheck(stepNr: integer); //PM-25-0030

    procedure KezimeresD18(Start: Boolean);



//    procedure meres_start(Sender: TObject);
    procedure nagyito1Click(Sender: TObject);
    procedure LVDTTablaSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);

    procedure OKClick(Sender: TObject);
    procedure e_mentes(Sender: TObject);
    procedure EgySor19();
    procedure Szamitas(p: integer);
    procedure RPuffTo_um;
    procedure AirPuffTo_um;     //21.07.02.

    function VesszoToPont(s: AnsiString): AnsiString;
    procedure Etalon_adatokKeyPress(Sender: TObject; var Key: Char);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure meres_stop(Sender: TObject);

    procedure TabmeresEnter(Sender: TObject);
    procedure mert_mentesMind(Sender: TObject);
    function changeDecimalMark(s: string): string;  //PM-25-0030
    function getDateAndTimeFormat(): String;      //PM-25-0030
    function getFileName(): string;            //PM-25-0030
    function getFilePaths(): TstringArray;      //PM-25-0030
    procedure crdef(c: Tcursor);
    procedure etablaGetCellColor(Sender: TObject; ARow, ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);

    procedure diagram(Sender: TObject);
    procedure Clrd(Sender: TObject);
    procedure nodiag(Sender: TObject);
    procedure kilepClick(Sender: TObject);
    procedure etabla_jog(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
    procedure user(u: integer);

    procedure rajzszamChange(Sender: TObject);
    procedure formcloseQuery(Sender: TObject; var CanClose: Boolean);
    procedure peek(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure origgo(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);

    procedure minosit;
    procedure Sorminosit(sor: integer);    //14.10.30.

    procedure e_tolt2022(MSor: integer);

    procedure EColHeader; //Etabla header fordítás

    procedure S_tolt14(Sender: TObject);
    procedure s_betoltcsere(Sender: TObject);
    procedure ujraszamit(Sender: TObject);
    procedure Etabla_Hint(Sender: TObject; ARow, ACol: Integer; var hintstr: string);
//    procedure kalib_1(Sender: TObject);
    procedure tendencia(Sender: TObject; Canvas: TCanvas; ACol, ARow: Integer; AState: TGridDrawState; ARect: TRect; Printing: Boolean);
//    function  aut_kal(Sender: TObject):boolean;
    function MetrixAut_kal(Sender: TObject): boolean;

    procedure Kalibralva;

    procedure etalon_meres(Sender: TObject);
    procedure Testkm(Sender: TObject);
    procedure D_keypress(Sender: TObject; var Key: Char);
    procedure d_ment(Sender: TObject);
    procedure d_kodol;
    procedure kodol(var s: string);
    procedure kalkov(Sender: TObject);
    procedure D_tablaIsPasswordCell(Sender: TObject; ARow, ACol: Integer; var IsPassword: Boolean);
    procedure s_null(Sender: TObject);
    procedure s_to_at(Sender: TObject);
    procedure Xto_at15(x: real);

    procedure Prb(Sender: TObject);
    procedure Button50Click(Sender: TObject);
    procedure meretszerk(Sender: TObject);

    procedure Timer3Timer(Sender: TObject);
    procedure Button25Click(Sender: TObject);
    procedure KalibNaplo(es: string);
    procedure cbEditSenName(Sender: TObject);
    procedure s_be(Sender: TObject);
    function WRSCell(r, fh: integer): boolean;
    procedure fejlec;

    procedure Sx_null(r: integer);
    procedure Dot(xx: real; i: integer; c: TColor);
//    function  S_Ok(sa,sb,sc,sd,i:integer; var a,b,c,d: real):boolean;
    procedure CheckBox3Click(Sender: TObject);
    procedure PLC_IN23;
    procedure KodkezelesVanClk(Sender: TObject);
    procedure LVDTTablaGetCellColor(Sender: TObject; ARow, ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure set_F0mz(Sender: TObject);
    procedure xms(ms: dword);
    procedure MatrixVanSetup(Sender: TObject);
    procedure stopCodeReader(Sender: TObject);

    procedure StartSR600(Sender: TObject);
    procedure OpChange(Sender: TObject);
    procedure ZMind(Sender: TObject);
    function Median(sensor: integer; u: real): real;

    procedure Mentkeres(Sender: TObject);

///////////////////////////


    procedure HosszElhuzas_BE();
    procedure HosszElhuzas_KI();



    procedure resetAllOutpts();


///////////////////////////////////////////

    function Lftofile(s: string): string;
    function PLCInp(b: integer): boolean;
    function PLCOut(b: integer): boolean;
    procedure LoadAktTend(sender: TObject);
    procedure SaveAktGep(Sender: TObject);
    procedure SaveAktTend(Sender: TObject);
    procedure SelCNC(NewCNC: integer);

    function Robot2Inp(b: integer): boolean;
    procedure PLC_Reset(b: integer);
    procedure PLC_set(b: integer);
    procedure ResetR2(b: integer);
    procedure SetR2(b: integer);

    procedure BitSet(var I64:UInt64; b: integer);
    procedure BitReSet(var I64:UInt64; b: integer);


///////////////////////
///
///
    procedure meres_stop2(Sender: TObject);
    procedure btnIOPanelClick(Sender: TObject);

    procedure Ment4Exit(Sender: TObject);
    procedure HNSSaveIni(Sender: TObject);

    procedure PingLPMSys(Sender: TObject);

    procedure sQLConnect(Sender: TObject);
    procedure sQLDisconnect(Sender: TObject);
    procedure SQLGetDate(Sender: TObject);
    procedure sQLConnectMent(Sender: TObject);
    procedure ADOConnAfterConnect(Sender: TObject);
    procedure ADOConnAfterDisconnect(Sender: TObject);
    procedure SQLEngClick(Sender: TObject);
    procedure EtoltPrb(Sender: TObject);

    function IntToBin(value: LongInt; digits: integer): string;
    procedure tendShift(Sender: TObject);
    procedure etelonEllclk(Sender: TObject);

    procedure Matrix10sec(Sender: TObject);
    procedure KodHosszExit(Sender: TObject);
    procedure KodVegExit(Sender: TObject);

    function KodTeszt(s: ansistring): boolean;
    procedure D_tablaGetEditorType(Sender: TObject; ACol, ARow: Integer; var AEditor: TEditorType);

    procedure NegyTizedesClick(Sender: TObject);
    procedure MKilepes(Sender: TObject);
    procedure MJelszoChange(Sender: TObject);
    procedure MJelszoKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure EntertoTab(Sender: TObject; var Key: Char);
    procedure TabEnter(Sender: TObject; var Key: Char);
    procedure D_tablaClick(Sender: TObject);
    procedure D_tablaClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure DTorles(Sender: TObject);
    procedure Nemtorol(Sender: TObject);

    procedure datMentes(Sender: TObject);
    procedure szFelugyeletclick(Sender: TObject);
    procedure SvillogClick(Sender: TObject);
    procedure SzenTeszt(S1, S2, SE: integer);
    procedure SzenAlapra(Sender: TObject);
    procedure etablaCellValidateWide(Sender: TObject; ACol, ARow: Integer; var Value: WideString; var Valid: Boolean);
    procedure etablaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure TXStartM(Sender: TObject);
    function DispHist(var D, T: real; Digit: integer): string;
    procedure OpenLVDT(Sender: TObject);
    procedure CloseLVDT(Sender: TObject);
    procedure OpenRobot(Sender: TObject);
    procedure CloseRobot(Sender: TObject);

    procedure LVDT;
    procedure FOGProc(sender: TObject; FSen: integer);
    procedure Airgage;
//    procedure ReadTemp(Sender: TObject);
    procedure Robot;

    procedure prbMXClick(Sender: TObject);
    procedure RobotengedelyezveSetup(Sender: TObject);
    procedure KalibgyakExit(Sender: TObject);
    procedure MindenMeretLatszik(Sender: TObject);

    procedure etablaSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);


//LPMSys MySql rutinonk ********************************************************
    procedure ConnectSQL(Sender: TObject);
    procedure ConnectSQLDisconnect(Sender: TObject);
    procedure MySQL_SaveClick(Sender: TObject);
    procedure CreateLogTable_t16(Sender: TObject);

    procedure MyRefresh(Sender: TObject);
    procedure APrb_t16(Sender: TObject);
    procedure AudiConnectionAfterConnect(Sender: TObject);
    procedure AudiConnectionAfterDisconnect(Sender: TObject);
    procedure AudiConnectionConnectionLost(Sender: TObject; Component: TComponent; ConnLostCause: TConnLostCause; var RetryMode: TRetryMode);
    procedure AudiNaplo_t16(Part: string; ECode: integer);

    procedure naploMind(Sender: TObject);
    procedure TabSheet2Show(Sender: TObject);
    procedure AutoRestartClick(Sender: TObject);
    procedure Button4Click(Sender: TObject);
    procedure KodMaskExit(Sender: TObject);
//******************************************************************************
    procedure Robotnaplo(Sender: TObject);
    procedure OpenDCM(Sender: TObject);
    procedure CloseDCM(Sender: TObject);
    procedure ButtonCMDClick(Sender: TObject);
    procedure _SaveRPar(Sender: TObject);
    procedure _LoadRPar(Sender: TObject);

    procedure ZoldGClick(Sender: TObject);
    procedure cbForbidStartWithoutWpClick(Sender: TObject);
    procedure CsakAjtoZarvaClick(Sender: TObject);

    procedure Mment(Sender: TObject);
    procedure Kbd_down(Sender: TObject; var Key: Word; Shift: TShiftState);

    procedure Edit_Enter(Sender: TObject);
    procedure Edit_PWExit(Sender: TObject);
    procedure TouchEnClick(Sender: TObject);
    procedure WatchDogClick(Sender: TObject);
    procedure E_Tablasortorles(Sender: TObject);
    procedure ShiftTend;
    procedure OpenSJ220(Sender: TObject);
//SJ220
    procedure SJ220VanSetup(Sender: TObject);
    procedure CloseSJ220(Sender: TObject);
    procedure SJ220_IN;
//


    function kteszt_AF(KS: integer): boolean;
//    procedure MintaEllenorzesClick(Sender: TObject);
    procedure ValidMinGyakExit(Sender: TObject);
    procedure ValidMaxGyakExit(Sender: TObject);
    procedure ValidMinClear(Sender: TObject);
    procedure ValidMaxClear(Sender: TObject);
    procedure increment_db(increment: boolean);

    procedure VilagitasVanClick(Sender: TObject);
    procedure VilagitasClick(Sender: TObject);
    procedure RobotUzemBe(Sender: TObject);
    procedure RobotUzemKi(Sender: TObject);
    procedure EdessegGyakExit(Sender: TObject);
    procedure ErdessegClear1(Cnt: integer);
    procedure ErdessegClear2(Cnt: integer);
    procedure ErdessegClear3(Cnt: integer);

    function isRMeasNeeded(): boolean;

    procedure kalkov_OK(Sender: TObject);
    procedure SJ220Return();
//    procedure SavePLCIO(Sender: TObject);
    procedure btnInsertRowClick(Sender: TObject);
    procedure stopCodeReading(Sender: TObject);
    procedure Button23Click(Sender: TObject);
    procedure MinatekerekPozclick(Sender: TObject);
    procedure InitStabla(Sender: TObject);
    procedure LoadSTabla(Sender: TObject);
    procedure SxSTabla(Sender: TObject);
    procedure STablaGetCellColor(Sender: TObject; ARow, ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure DeleteTabla(Sender: TObject);
    procedure CntTeszt(Sender: TObject);
    procedure xxST(Sender: TObject);
    procedure CommNaploClick(Sender: TObject);
    procedure Mmteszt(Sender: TObject);
    procedure Label54Click(Sender: TObject);
    procedure OperatorKalibNullClick(Sender: TObject);

    procedure Inc_dbClick(Sender: TObject);
    procedure Memo1DblClick(Sender: TObject);
    procedure chkLogClick(Sender: TObject);
    procedure ErdessegC1(Sender: TObject);
    procedure ErdessegC2(Sender: TObject);
    procedure ErdessegC3(Sender: TObject);

    procedure edtPWEnter(Sender: TObject);
    procedure KapcsOKClick(Sender: TObject);

    function CheckErros: integer;
    procedure RobotInfoRefresh;
    procedure SetupStatusPanel;
    procedure SetStatusWidth(sender: TPanel; var w: integer);
    procedure FormResize(Sender: TObject);
    procedure pnl_Meas_BottomPanelResize(Sender: TObject);
    procedure btnMaximClick(Sender: TObject);
    procedure btnExitClick(Sender: TObject);
    procedure btnMinimizeClick(Sender: TObject);
    procedure OpenNyomas(Sender: TObject);
    procedure ClosePress(Sender: TObject);
    procedure PModulVanSetup(Sender: TObject);
    procedure Press;
    procedure PTablaMentes(Sender: TObject);
    procedure NyomasTablaGetCellColor(Sender: TObject; ARow, ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure NyomasTablaSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure S_beallSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure cbPTablaClick(Sender: TObject);
    procedure PTablaMinMax(Sender: TObject);
    function PSAvg(Sen: integer): string;
    function AirgageAvg(Sen: integer): string;

    procedure NyomasTablaCanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
    procedure OpenAirgage(Sender: TObject);
    procedure CloseAirgege(Sender: TObject);
    procedure AirGModulSetup(Sender: TObject);
    procedure btn_AirgageCMD(Sender: TObject);
    procedure AirGTablaSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
    procedure AirGTablaGetCellColor(Sender: TObject; ARow, ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure AirGageTablaMentes(Sender: TObject);
    procedure AirgTabla_mzOff(Sender: TObject);
    procedure cbAirgageClick(Sender: TObject);
    procedure AirGTablaCanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
    procedure cbAirgOffsetNullClick(Sender: TObject);

    function Ptoum(sensor: integer; px: real): real;
    procedure btnEtalonNullClick(Sender: TObject);
    procedure btnNormalClick(Sender: TObject);
    procedure cbMeretClick(Sender: TObject);
    procedure MeretTablaMentes(Sender: TObject);
    procedure MeretSetup(Sender: TObject);
    procedure MeretTablaPar(Sender: TObject);
    procedure btnMouseEnter(Sender: TObject);
    procedure btnMouseLeave(Sender: TObject);
    procedure TabbelepShow(Sender: TObject);
    procedure pl_TopMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure TouchKeyDrawKey(Sender: TObject; Key: TAdvTouchKeyItem; Canvas: TCanvas; Down: Boolean; Rect: TRect; var DefaultDraw: Boolean);
    procedure Edit_KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure PageControl1Change(Sender: TObject);
    procedure ShowFormula(Sender: TObject);
    procedure meresFeldogozas(Sender: TObject);
    procedure mereseRandom(Sender: TObject);
    procedure sgTesztDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
    procedure CopyNomEtalon(Sender: TObject);
    procedure SavePLCIO(IOFile: string);

    procedure CopyDraw(Sender: TObject);
    procedure FileNameCheck(Sender: TObject; var Key: Char);
    procedure EditNewDrawChange(Sender: TObject);
    procedure diagramSPV(Sender: TObject);
    procedure MeretTorles(sender: TObject);
    procedure CopyRz(Sender: Tobject);
    procedure KalibralasNullazas(Sender: TObject);
    procedure DevBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure btnSaveCurClick(Sender: TObject);

//Multilang
    procedure btnLoadCurClick(Sender: TObject);
    procedure btnLoadLanguage(Sender: TObject);
    procedure btnImgHU(Sender: TObject);
    procedure btnImgUS(Sender: TObject);
    procedure btnImgDE(Sender: TObject);
    procedure Button3Click(Sender: TObject);
    procedure btnImgSP(Sender: TObject);
    procedure Show2020Click(Sender: TObject);

    function SetUserLang(Sender: TObject): boolean;
    procedure Edit_UserExit(Sender: TObject);
    procedure FindLNG(Sender: TObject);
    procedure MSG_Visible(Sender: TObject);
    procedure MSG_Click(Sender: TObject);
    procedure MSG_T2(Sender: TObject);
    procedure MSG_T1(Sender: TObject);
    procedure btnBelepEnter(Sender: TObject);
    procedure btnBelepExit(Sender: TObject);
    procedure btnImgUser(Sender: TObject);

    procedure SetUzenet(S: string; bkColor: Tcolor);

    procedure RefressMSS(User: boolean);
    procedure xxxx(Sender: TObject);
    procedure btnRefMSSClick(Sender: TObject);
    procedure SaveMess(Sender: TObject);
    procedure MultiLNGPanel(Sender: TObject);
    procedure AutLNGClick(Sender: TObject);
    procedure SavePLCIObtn(Sender: TObject);
    procedure LoadPLCIObtn(Sender: TObject);
    procedure RefDLGClick(Sender: TObject);
    procedure DevModeClick(Sender: TObject);
    procedure PLC_INPOL(Sender: TObject);
    procedure Button27Click(Sender: TObject);
    procedure btnRndMClick(Sender: TObject);
    procedure MSGCaptionMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure CRelativeClick(Sender: TObject);
    procedure MotorSpeedExit(Sender: TObject);
    procedure MotorSpeed2Exit(Sender: TObject);
    procedure SetMotorSpeed(DCMSpeed: ShortInt);
    procedure cbFormulaClick(Sender: TObject);
    procedure MSTest(Sender: TObject);
    procedure TablaSzerkClick(Sender: TObject);
    procedure AirGTablaDblClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure cbPtoum_SqrtfvClick(Sender: TObject);
    procedure FOG1Openlick(Sender: TObject);
    procedure btnCloseFOG1Click(Sender: TObject);
    procedure cbFOGSenClick(Sender: TObject);

    procedure FOGSenTablaInit;
    procedure btnKeyClick(Sender: TObject);
    procedure Button34Click(Sender: TObject);
    procedure cbRobotStopLathatoClick(Sender: TObject);
    procedure s1Teszt0(Sender: TObject);
    procedure S3150Mentes(Sender: TObject);
    procedure cbElhuzasClick(Sender: TObject);

    function SzenzorElhuzva: integer;
    function SzenzorKitolva: integer;
    procedure cbKitolasClick(Sender: TObject);
    procedure FOG2Openlick(Sender: TObject);
    procedure btnCloseFOG2Click(Sender: TObject);
    procedure JRKOpenlick(Sender: TObject);
    procedure JRKclose(Sender: TObject);
    procedure btnCloseFOG1Clickxx(Sender: TObject);
    procedure Op1Start(Sender: TObject);
    procedure Op2Start(Sender: TObject);
    procedure cbAutoStartClick(Sender: TObject);
    procedure btnLocalLogClick(Sender: TObject);
    procedure ReadTempLog(Sender: TObject);

    procedure ShowHelp(Sender: TObject);
    procedure KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure KeyUP(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);

    procedure RefCalDisp;
//    procedure edtBrChange(Sender: TObject);
    procedure cbEtalonDiagramClick(Sender: TObject);
    procedure btnEtalonDigClick(Sender: TObject);
    procedure SaveEtalLog(Sender: TObject);
    procedure LoadEtalLog(Sender: TObject);
    procedure EtalLogAppend(Sender: TObject);
    procedure EtalonDisp(Sender: TObject; Shift: TShiftState; X, Y: Integer);
    procedure DMCKellClick(Sender: TObject);
    procedure cbKodtrimClick(Sender: TObject);
    procedure edtKodStartExit(Sender: TObject);
    procedure edtTestKodMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
    procedure MotorCntExit(Sender: TObject);

    procedure SetETablaCW(cw: integer);
    procedure cbTKompClick(Sender: TObject);
    procedure edDarabCExit(Sender: TObject);

    procedure SetTComp;
    procedure edtManCodeEnter(Sender: TObject);
    procedure edtManCodeExit(Sender: TObject);
    procedure LTH_Kodcsre_Exit(Sender: TObject);
    procedure DMC_Replace(Sender: TObject);
    procedure settempClk(Sender: TObject);

    procedure cbDebugClick(Sender: TObject);
    procedure debugListMseq(mseq: integer);

    procedure cbDebug2secClick(Sender: TObject);
    function WDog(msec: integer): boolean;
    function Wait_msec(msec: integer): boolean;    //23.01.05.

    function CheckTimer(msec: integer): boolean;
    procedure Button60Click(Sender: TObject);
    procedure btnStepClick(Sender: TObject);
    procedure btnSetMseqClick(Sender: TObject);
    function ElhuzasTest: boolean;
    procedure StesztClick(Sender: TObject);
    procedure cbFelfekvesClick(Sender: TObject);
    procedure OpenTMP(Sender: TObject);
    procedure TMPClose(Sender: TObject);
    procedure Set_EtalonTemp(Sender: TObject);
    procedure Set_PartTemp(Sender: TObject);
    procedure edtSensorPullLimitExit(Sender: TObject);
    procedure s_Load(Sender: TObject);
    procedure cbTWCamClick(Sender: TObject);
    procedure s_mentes(Sender: TObject);
    procedure TMPCommRxChar(Sender: TObject; Count: Integer);
    procedure cbTempDelayClick(Sender: TObject);
    procedure clickElhuzasteszt(Sender: TObject);
    procedure Button65Click(Sender: TObject);
    procedure Button66Click(Sender: TObject);
    procedure cbEditPLCClick(Sender: TObject);
    procedure PLCTablaMentes(Sender: TObject);
    procedure PLCOUTTabShow(Sender: TObject);
    procedure POUTGridClickCell(Sender: TObject; ARow, ACol: Integer);
    procedure POUTGridGetCellColor(Sender: TObject; ARow, ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
    procedure POUTGridDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
    procedure cbPLCDirectClick(Sender: TObject);

    procedure SetOEM(OEM: Boolean);
    procedure SaveDim(Sender: TObject);
    procedure CRDBGrid1CellClick(Column: TColumn);
    procedure edtTempDelayExit(Sender: TObject);
    procedure ClearMotorCnt(Sender: TObject);
    procedure edtManCodeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure btnLicenceClick(Sender: TObject);
    function  chkLicence:integer;

    //m set
    procedure edtHezagoloChange(Sender: TObject);
    procedure btnSetRefClick(Sender: TObject);
    procedure ChmCalculatorClick(Sender: TObject);
    procedure btnSet_mClick(Sender: TObject);
//
    procedure LPMSys_MInit(Sender: TObject);
    procedure LPMSys_MLoad(Sender: TObject);
    procedure LPMSys_MSave(Sender: TObject);
    procedure TEMPGyakClr(Sender: TObject);
    procedure btnTesztClick(Sender: TObject);
    procedure cbCheckTempSenPosClick(Sender: TObject);
    procedure cbExtMeasUsedClick(Sender: TObject);
    procedure edtExtMeasSenNrChange(Sender: TObject);
    procedure timerTestTimer(Sender: TObject);
    function readIoLayout():boolean;
    procedure setAutoLogoutParameters();                  //PM-25-0021
    procedure tpLogOutChange(Sender: TObject);            //PM-25-0021
    procedure btnAddLogOutTimeClick(Sender: TObject);     //PM-25-0021
    procedure btnRemLogOutTimeClick(Sender: TObject);     //PM-25-0021
    procedure AutoLogout();                               //PM-25-0021
    procedure CheckAutoLogout(Sender: TObject);           //PM-25-0021
    function SaveLogoutTimes():boolean;                   //PM-25-0021
    function LoadLogoutTimes():boolean;
    procedure btnStockCleanOnClick(Sender: TObject);
    procedure btnStockCleanOFFClick(Sender: TObject);             //PM-25-0021
    function isItNewMseq(): boolean;                      //PM-25-0024
    procedure stopRequested();                            //PM-25-0024
    function isMachineWaitingForPart(): Boolean;
    procedure switchMode();
    procedure dmcOkToRobot();                    //PM-25-0024
    procedure dmcNotokToRobot();                    //PM-25-0024
    procedure setjumpToNextStep(b: boolean);                  //PM-25-0030
    function isjumpToNextStep(): boolean;           //PM-25-0030

//--Gép specifikus methodok------------------------------------------
    procedure LedStart_1_BE();                  //PM-25-0030
    procedure LedStart_1_KI();                  //PM-25-0030
    procedure LedStart_2_BE();                  //PM-25-0030
    procedure	LedStart_2_KI();                  //PM-25-0030
    procedure LedSTOP_BE();                     //PM-25-0030
    procedure LedSTOP_KI();                     //PM-25-0030
    function MotorToNextPos(): boolean;                 //PM-25-0030
    procedure Motor_BE();                       //PM-25-0030
    procedure Motor_KI();                       //PM-25-0030
    function isMachineBased(): boolean;	        //PM-25-0030
    function isWPinPosition: boolean;		        //PM-25-0030
    function isWpOUT(): boolean;		            //PM-25-0030
    function isWpIN(): boolean;		              //PM-25-0030
    function isStockOPEN(): boolean;		        //PM-25-0030
    function isStockCLOSED(): boolean;	        //PM-25-0030
    function isRotationInPosition(): boolean;		//PM-25-0030
    function isEmOK(): boolean;                 //PM-25-0030
    function isEmergency(): boolean;		        //PM-25-0030
    function isStartRequested(): boolean;		    //PM-25-0030
    function isRCalibRequested(): boolean;		  //PM-25-0030
    function isRoughnessDone(): boolean;		    //PM-25-0030
    function isMeasDone(): boolean;		          //PM-25-0030
    procedure startToWatchRotPozEdge();           //PM-25-0030
    function isRotReachedMin(): boolean;           //PM-25-0030
    function isRotReachedMax(): boolean;           //PM-25-0030
    procedure countRotPozEdge(edgeType : string);           //PM-25-0030
    function getMeasUntilConditionAsInt():integer;       //PM-25-0030
    function isStopRequested(): boolean;		    //PM-25-0030

    function isCodeReadRequested(): Boolean;                        //PM-25-0030
    function isCodeOK(): boolean;		            //PM-25-0030
    procedure codeReading();                        //PM-25-0030
    procedure Tisztitas_BE();      //PM-25-0030
    procedure Tisztitas_KI();      //PM-25-0030
    procedure Csucs_Zar();      //PM-25-0030
    procedure Csucs_Nyit();      //PM-25-0030
    procedure Darab_BE();      //PM-25-0030
    procedure Darab_KI();      //PM-25-0030
    procedure Forgas_START();      //PM-25-0030
    procedure Forgas_STOP();      //PM-25-0030
    procedure startMeas();      //PM-25-0030
    procedure stopMeas();      //PM-25-0030
    procedure StartSJ220();      //PM-25-0030
    procedure Vilagitas_BE();      //PM-25-0030
    procedure Vilagitas_KI();      //PM-25-0030
    procedure Letolas_BE();      //PM-25-0030
    procedure Letolas_KI();      //PM-25-0030
    procedure SzenzorLazitas_BE(); //PM-25-0030
    procedure SzenzorLazitas_KI(); //PM-25-0030
    function ispushDownActive(): boolean; //PM-25-0030
    procedure FFBe();      //PM-25-0030
    procedure FFKi();      //PM-25-0030
    procedure Levego_BE();      //PM-25-0030
    procedure Levego_KI();      //PM-25-0030
    procedure LedRefresh(state : string);      //PM-25-0030
    procedure LedOFF();      //PM-25-0030
    procedure testToTitle(text: string);           //PM-25-0024
    procedure test(value: string);                 //PM-25-0024
    function isCalibNeeded(): Boolean;             //PM-25-0024
    function isAirSupplyAboveMin(): boolean;      //PM-25-0030
    function isCalibNeededSoon(): Boolean;                    //PM-25-0024
    procedure setCalibNeededToRobot();                    //PM-25-0030
    procedure resetCalibNeededToRobot();                    //PM-25-0030
    procedure calResultReset();                     //PM-25-0024
    function isCalibrationOK(): boolean;            //PM-25-0024
    procedure PLC_Proc_Measure(Sender: TObject);            //PM-25-0024
    procedure PLC_Proc_ShutDown();            //PM-25-0024
    procedure setMseq(newVal: integer);      //PM-25-0030
    function getMseq(): integer;             //PM-25-0030
    procedure setOutsWritten(b: boolean);     //PM-25-0030
    function getOutsWritten(): Boolean;        //PM-25-0030
    procedure enableStart();                  //PM-25-0030
    procedure disableStart();                 //PM-25-0030
    procedure PLC_Proc_RoughnessCalib();      //PM-25-0030
    procedure sendResultsToRobot(resultStr: String);           //PM-25-0030

    procedure setReadyToRobot();               //PM-25-0030
    procedure resetReadyToRobot();             //PM-25-0030
    procedure setBusyToRobot();                //PM-25-0030
    procedure resetBusyToRobot();              //PM-25-0030
    procedure setPartPresentToRobot();         //PM-25-0030
    procedure resetPartPresentToRobot();       //PM-25-0030
    procedure setCalNeededToRobot();           //PM-25-0030
    procedure resetCalNeededToRobot();         //PM-25-0030
    procedure setDmcNokToRobot();              //PM-25-0030
    procedure resetDmcNokToRobot();            //PM-25-0030
    procedure setDmcOkToRobot();              //PM-25-0030
    procedure resetDmcOkToRobot();            //PM-25-0030
    procedure setWpOkToRobot();                //PM-25-0030
    procedure resetWpOkToRobot();              //PM-25-0030
    procedure setWpNotOkToRobot();             //PM-25-0030
    procedure resetWpNotOkToRobot();           //PM-25-0030
    procedure setCalOkToRobot();               //PM-25-0030
    procedure resetCalOkToRobot();             //PM-25-0030
    procedure setCalNotOkToRobot();            //PM-25-0030
    procedure resetCalNotOkToRobot();          //PM-25-0030
    procedure resetAllResultsToRobot();          //PM-25-0030
    procedure clearDMC();                       //PM-25-0030
    procedure setCycleType(i: integer);          //PM-25-0030
    function getJudgement() : string;           //PM-25-0030
    procedure setBackKseq(cycleType: string);           //PM-25-0030
    function isStartableWithoutPart(): boolean;   //PM-25-0030


    function isStepConditionOk(stepNr: integer): Boolean; //PM-25-0030
    

    procedure evaluateMeas(Sender: TObject);
    procedure btnLevegoBEClick(Sender: TObject);
    procedure btnLevegoKIClick(Sender: TObject);
    procedure btnHosszElhuzasBEClick(Sender: TObject);
    procedure btnHosszElhuzasKiClick(Sender: TObject);
    procedure btnLetolasBEClick(Sender: TObject);
    procedure btnLetolasKIClick(Sender: TObject);
    procedure btnCsucsZarClick(Sender: TObject);
    procedure btnCsucsNyitClick(Sender: TObject);
    procedure btnDarabBEClick(Sender: TObject);
    procedure btnDarabKIClick(Sender: TObject);
    procedure btnMotorKIClick(Sender: TObject);
    procedure btnFFKIClick(Sender: TObject);
    procedure btnFFBEClick(Sender: TObject);
    procedure btnSJ220StartClick(Sender: TObject);
    procedure Button19Click(Sender: TObject);
    procedure btnMotorToNextPosClick(Sender: TObject);
    procedure btnMotorBEClick(Sender: TObject);
    procedure btnReSetAllClick(Sender: TObject);
    procedure cbEmCountingClick(Sender: TObject);
    procedure btnRCalibStartClick(Sender: TObject);
    procedure cbTempSensorAvailableClick(Sender: TObject);
    procedure tmrRotationTimerTimer(Sender: TObject);
    procedure btnNextStepClick(Sender: TObject);
    procedure btnCodeReadClick(Sender: TObject);
    procedure setCodeReadReqest(b: boolean);
    procedure btnMxPauseClick(Sender: TObject);
    procedure rgMeasUntilClick(Sender: TObject);
    procedure pnlUpdateHeaderInOutFileClick(Sender: TObject);
    procedure btnSaveResClick(Sender: TObject);    //PM-25-0030
    procedure updateFileHeader(path, fileName: string);   //PM-25-0030
    function isHeaderExistInFile(fileHandler: integer): boolean;  //PM-25-0030
    function rewriteFileHeader(currentContent: TStringArray): TStringArray;      //PM-25-0030
    function addFileHeader(currentContent: TStringArray): TStringArray;                               //PM-25-0030
    function getNewFileHeader():string;                       //PM-25-0030


//------------------------------------------Gép specifikus methodok--



    //

  private
//    LineData: Ansistring;
  metrixInVarNames :TSTringArray;
  metrixOutVarNames : TSTringArray;
  plcInPortCount: integer;
  plcOutPortCount: integer;
  procedure metrixAddVarName(var arr: TStringArray; varName: String);
  procedure setPlcVariables();

  public
  { Public declarations }
  procedure FormsInit;
  procedure setMetrixInVarNames();
  procedure setMetrixOutVarNames();
  procedure setPlcInPortCount(i : integer);
  procedure setPlcOutPortCount(i : integer);
  function getMetrixInVarNames(): TStringArray;
  function getMetrixOutVarNames(): TStringArray;
  function getPlcInPortCount():integer;
  function getPlcOutPortCount():integer;



  end;

function MSS(Mess, def: string): string; overload;

function MSS(Mess, def: string; const Args: array of string): string; overload;

procedure SMes(const Mess, def: string); overload;

procedure SMes(const Mess, def: string; const Args: array of const); overload;

function LogNow: string;

function FileNow: string;

function SQLNow: string;

procedure CopyVals(Sender: TObject);

function MSG_DLG(Msg, msgDef: string; DlgType: TMsgDlgType): TModalResult;

function strToFloatP(s: string): Real;



var
  startEdgeForMeas: integer;                    //PM-25-0030
  numberOfEdgesToMeas: integer;                  //PM-25-0030
  partPresentStatus: Boolean = false;           //PM-25-0030
  possibleToStart : boolean = false;            //PM-25-0030
  rCalibRequest: boolean = false;               //PM-25-0030
  prevMotorPos: boolean;                        //PM-25-0030
  calResult: TCalResults;
  progSetupDone: boolean = false;
  stopRequest: Boolean = false;                 //PM-25-0024
  startRequest: Boolean;                        //PM-25-0024
  codeReadRequest: Boolean;                        //PM-25-0030
  originalTitle: string;
  NewMSeq: boolean;
  outsWritten: boolean;
  jumpToNextStep: boolean;                      //PM-25-0030
  calibCycle: boolean;                          //PM-25-0030
  cycleType: string = 'n.a';                            //PM-25-0030
  prevRotPosStatus: boolean;                      //PM-25-0030
  edgeCounter : integer = 0;                    //PM-25-0030

  //------IO-k--------------------------PM-25-0017----------
  //PLC, Robot inputok változói
  //ToDo

  //---------------------------------------IO-k-PM-25-0017------

  archiver: TZipForge;
  Poz_meres: boolean = true;
  AktRow: integer;
  LastCheckedHour: Integer = -1;                //PM-25-0021

 //  A5_Ok:boolean;
  FF_Timer: integer;
  LibHndl1: Integer = 0;       //CNC1 FOCAS
  LibHndl2: Integer = 0;       //CNC2 FOCAS
  LibHndl3: Integer = 0;       //CNC3 FOCAS
  LibHndlAkt: integer = 0;
  CNCTim: integer;
  TST: boolean = True;
  M_Timer: DWord;
  EH_Timer: DWord;
  frmMain: TfrmMain;
  r_puff: array[1..100, 0..510] of longword;
  Air_puff: array[1..100, 0..510] of SmallInt;
  mx, mxTemp: integer;     //   mx2,
  min, max, atlag: real;
  d1min, d1max, d2min, d2max: real;
  M_Akt, D_Akt: real;
  z_const: array[1..50] of Real;
  m_const: array[1..50] of Real;
  fu_const: array[1..50] of Real;
  f_const: array[1..50] of Real;
  pu_Offset: array[1..50] of Real;
  m2_const: Real = 0.015; //minden szenzorra állandó
  p1_const: Real = 1900;  //minden szenzorra állandó


//Butterworth szűrőhöz
  Dat2: array[0..10] of real;
  FDat2: array[0..10] of real;
  FogZero, FAkt: real;
  HDat2: array[0..10] of real;
  HFDat2: array[0..10] of real;
  HomlokZero, HAkt: real;

////
  P_Akt: array[0..50] of Real;
  CS_Akt: array[0..50] of Real;
  micron: array[1..50] of Real;      //korrekcio
  micronD: array[1..50] of Real;      //korrekcio

  S_Kal: array[0..50] of Real;          //kalibráláskor az átlagok ideírádnak

  f_korr: array[1..50] of Real;      //t

  ho_komp: array[1..50, 0..10] of Real;
  h_pre: integer;
  adat_szamlalo: LongWord;
  m_seq, LastM_seq, Stop_seq{, DMC_seq}: integer;
  FCiklus: integer;
  a_seq: integer;
  f_seq: integer = 0;
  T1Time: integer = 200;

//  s_micron : Array[1..50,0..999] of Real;  //micronadatok
//  S_micron0: Array[1..50,0..999] of Real;

  Last5: array[-2..50, 0..26] of real;
  L5p: integer;
  Disp: array[1..50, 1..2] of real;
  LPVal: array[0..50] of real;
  S_filt: array[0..1500] of Real;          //számított szürt értékek
 // s_m_OK:    Array[1..50,0..1500] of byte;
  etw: array[0..50] of integer;
  Tend: array[1..50, 1..10] of real;
  s_avg: array[1..50, 1..20] of integer;  //szűrő adatok
  s_avgR: array[1..50, 1..20] of Real;    //szűrő adatok
  Medi: array[1..50, 0..20] of real;
  Wind: array[0..20] of real;
  LP_Current, TC_Display, ZCurrent, TP_Display: real;
  CRelClick: Boolean;
  ap: integer;
  gep: integer;
  TempS: Ansistring;
  Akt_dolgkod, Akt_dolgnev, Akt_jelszo: ansistring;
  AktCNC: integer = 1;

  SQLTabla: string;//2024.11.29.

  SColor: array[1..12, 1..32] of Tcolor;
  sc, sr, AktTabla: integer; //    et_w
  Kalibralni: integer = 0;
  KalibralniMost: TDateTime;
  dbCnt: integer = 0;
  s13a, s13b: real;
  eleresi_ut: AnsiString;


//  uzenet_hibas_dolgaz : AnsiString =Fms('M0001',M0001);//  'Hibás jelszó vagy dolgozó ';      //#
  uzenet_hibas_etalonaz: AnsiString;
  uzenet_hibas_adat: AnsiString;
  uzenet: AnsiString;
  oldnr: Ansistring;
  s: Ansistring;
  feltoltve: boolean;
  F: TextFile;
  dialog_br, dialog_db: Ansistring;
  cx, cy: integer;
  k_seq, LastKseq: integer;
  uz0: integer = 0;
  VTM_File: Tinifile;
  DefMess: Tinifile;
  D_menteni: boolean = false;
  dolg: integer;
  mertdb: integer;
//  kezimeres:Integer;

  stopper: dword;
  DPar: integer;
  f3sor: integer;
  comport: Ansistring;
  // akr konc par
  kPar1, kPar2: integer;
  dx: integer = 2;
  HS: integer;
  puff: AnsiString;
  Dir: string;
  res1, res2, res3: integer;
  State: TKeyboardState;
  mxS: array[1..20, 1..10] of real;
  mpx: integer;
  P_Ref, PS, PSKorr: Real;
  PLC_RxOk: Boolean;  //global
  PLCInput: UInt64 = 0;
  PLCInputLast: UInt64 = 0;
  STApos: integer = 0;         // Stepper pos //RobotInput

  PLCOutput: UInt64 = 0;
  PLC_Output: PLC_puffer;
  PLC_DirectOut: Cardinal = 0;
  PLCRx: PLCRX_puffer;
  LPMRec: LPMSysRec;
  STAposLast: integer = 0;     //Stepper pos. RobotInput

//  btnStop150:boolean=false;
  Meresmegszakitva: boolean;
  EM_cnt: integer = 0;
  MeresDt, CiklusIdo, MIdo: TdateTime;
  MessTimer: DWord = 0;
  ADTimer: integer;
  pngTime: integer;
  HNSPuff: ansistring;
  HNSsr: TSearchRec;
  SQLCnt: integer = 0;
  xxx: array[1..100] of byte;
  errCnt: integer;
  SRCodeTimer: DWord;
  D_torolni: integer = -1;
  MotorCnt, MotorLHCnt, MotorCTemp: integer;
  M_ImpLast: boolean;
  DCMotorSpeed: int8 = 100;
  DCMotorSpeed2: int8 = 100;
  MotorCntImp: Integer = 16;
  MKerekEl: boolean;
  SargaG: boolean;
  ZoldClick, PirosClick: boolean;
  Etalon_timer: integer;
  EtalonID_OK: boolean;
  DMC_OK: boolean;
  DCM_Tipus: integer;
  SensorError: integer;
  SenErrCnt: integer;
  robotErrCnt, KrantenErrCnt, LPMSysErrCnt: integer;
  KeziS: integer = 0;
  RX_puff: RX_puffer;
  ROut: Robot_puffer;
  RIn: Robot_puffer;
  ROutLast: Uint64;
  RInLast: UINt64;

  //remap array
  RemapIO: Boolean = false;
  PLC_O: array[1..24] of byte;
  PLC_I: array[1..24] of byte;
  RemapRIO: Boolean = false;
  PLC_RO: array[1..24] of byte;
  PLC_RI: array[1..24] of byte;
  ///

  PressPuff: Press_puffer;
  AirGPuff: AirG_puffer;
  DMCRobotTimer: DWord = 0;
  MZold, MSarga, MPiros, MKar: integer;
  TX_Cnt: integer;
  SorPt: integer;
  RobotMod: boolean = false;
  RobAutoCnt, RobotAktiv: integer;
  BlinkCnt: integer;
  TikTak: ansiChar;       //   \/
  ComStatus: ansistring = '----';

// S átlagok számításhoz, um-ben
  sen: array[1..50] of Real;  //micronadatok

  ETablah: integer = 25;         //etabla sor magasság

  Szemet: array[-1..1000] of byte;
  TX_Stack: array[0..260] of byte;
  StW: integer = 0;
  StR: integer = 0;


//LPMSys
  Audi2D: string;
  DMC, ScanTime: string;
  KeziDMC: string;
  AudiECode: integer;
  SQLwdt: DWord;
  CKTimer: DWord;
  AreconnCnt: integer;
  SR_Seq, NO_Green: integer;
  NOReadyTimer: integer = 0;
  PneuStopper: DWord;
  RobOk: boolean = false;
  AirGCnt: integer;
  PortRef: integer;
  ComPorts: Tstringlist;
  ComErr1, ComErr2, ComErr3, ComErr4, ComErr5: ansistring;
  RxErrCnt: integer = 0;
  FogErrCnt: integer;
  TX_tick: DWord;
  LefTimer: DWORD;
  VakumTimer: DWORD;
  Init: boolean = true;
  SJStatus: integer;
  Ra, Rz, RMax: real;
  RaTemp, RzTemp, RMaxTemp: real;
  RaTemp1, RzTemp1, RMaxTemp1: real;
  RaTemp2, RzTemp2, RMaxTemp2: real;
  RaTemp3, RzTemp3, RMaxTemp3: real;
  roughnessDone: Boolean = false;

  ////////////////////
  ValidMindbCnt: integer = 0;
  ValidMaxdbCnt: integer = 0;
  ErdessegdbCnt1: integer = -1; //érdesség kell
  ErdessegdbCnt2: integer = -1;
  ErdessegdbCnt3: integer = -1;
  ValMin: boolean = true;       //Min validálás szükséges
  ValMax: boolean = true;       //Max validálás szükséges
  KalibKell: boolean = true;    //Max validálás szükséges
  ErdessegKell: boolean = true; //Erdesség mérés szükséges
  TEMPGyakdbCnt:Integer=1;
  TEMPGyakdb:Integer=0;




  KerekLent: boolean;
  UjRz: boolean = false;
  RzOk1, RzOk2, RzOk3: boolean;
  FFKikapcsolva: boolean = false;
  MotorPrell: integer;
  SF, SH: integer;
  PSmin, PSmax, PSOffset: array[1..8] of real;
  PSP: array[1..8, 1..100] of integer;
  Pcnt: integer;
  DISPL, PAkt: array[1..8] of real;
  AVGn: integer = 10;
  OffsetTemp: boolean;


  //Airgage változók
  PTank: real = 2000;
  AirgP: array[1..25, 1..25] of integer;
  AirgSAvg: array[1..25] of real;
  AirgOffset: array[1..25] of real;
  AirgDISPL: array[1..25] of real;
  AirgOffsetTemp, AirgOffsetEnabled: boolean;
  Airg_m: array[1..25] of real;
  Airg_z: array[1..25] of real;
  AgPcnt: integer;
  Etalog: array[0..50, 1..10] of real; //0-50 sor  25tétel



   //Méret tábla
  MeretZ: array[1..20] of real;
  //

  PanelDrag: boolean;
  MSG_Tab: Integer = 0;
  MSG_Result: TModalResult;
  TempUser, TempPW: string;
  BelepAktiv: boolean;
  PLCIOFirst: Boolean = true;
  OldPLC: Boolean = false;
  SStep: Boolean = false;
  KeziLefujasBE: boolean = false;
  KeziElhuzasBE: boolean = false;

//  UzenetTimer:integer=0;
  Uzenet_seq: Integer = 0;
  SensorPLimit: integer = 200;
  NextMeasureMin: integer;
  FlagLeft: Integer = 34;
  MSG_ID: Integer = 0;
  Kozel_a_kalib: Boolean = false;
  ClickTimer: Integer = 2;
  OEM: Boolean = false;
  CurrentLNG: string = 'Hungarian';
  UserLNG: string;
  LastMess, LastCap, LastDef: string;
  Last2Mess, Last2Def: string;
  LastArgs: array[0..3] of string;
  Last2Args: array[0..3] of string;
  LastDLG, LastDLGDef: string;        //fordításhoz mentés




//{$IFDEF LTH_EB0748}
  LVDT_sen: integer = 24;    //28db LVDT szensor
  FOG_sen0: integer = 21;    //LVDT_sen;    //
  FOG_Sens: Integer = 0;     //0db opto Fogütés opto szenzor1
  Temp_Sensor: Integer = 0;
  SensorTablaRowCnt: integer = 26; //1+LVDT_sen+FOG_Sens;
  //-----
  TRow: integer = 22;        //tábla sorok száma
  et_sor: integer = 23;        //+3xRz
  RzSor: Integer = 22;
//{$endif}

  NDebug: boolean = true;
  assOrig: TAssertErrorProc;
  assRepLine: integer;
  assRep: Boolean = true;
  DebugTimer: integer;
  form5Active: Boolean = false;
  FHiba: integer = 0;
  EList: string;
  RszKey: string;
  init2: boolean = false;
//  PlsLVDT: boolean = false;
  M_Seq2: integer;
  SHiba: integer = 0;
  ADSerial: AnsiString = '0G_';
  TMPCelsius, TMPCMeter: Real;
  PLCOutEmpty: Boolean = true;
  StopbtnBlink: boolean = false;
  NeedEmStopAck: Boolean = false;
  D18Cnt: integer;
  D18Merve:boolean=false;
  D18Hexagon, D18: Real;
  SHexagon: Integer; //PM-25-0002
  I6Cnt,I6Fifo: UInt8;

  PrgLicence:integer=0;
  KMeretTimer:integer;
  KMeretMax:Integer=20;

  RefP50Sensor:Real;
  RefSensor: Real;
  SmSensor:integer=1;
  Hezagolo:real=50;
  Akt_m:Real=1;
  mx_meresszam: integer = 100; //PM-25-0030: változó lett érték OEM setupon beállítható

  //EB-0796-PLC kimenetek
  O_FF: integer;       //PM-25-0030
  O_LevegoBE: integer;       //PM-25-0030
  O_CsucsZAR: integer;       //PM-25-0030
  O_CsucsNYIT: integer;       //PM-25-0030
  O_MdarabBE: integer;       //PM-25-0030
  O_MdarabKI: integer;       //PM-25-0030
  O_Vilagitas: integer;       //PM-25-0030
  O_HSzenzorEl: integer;       //PM-25-0030
  O_MdarabLE: integer;       //PM-25-0030
  O_LefujasBE: integer;       //PM-25-0030
  O_LedG1: integer;       //PM-25-0030
  O_LedG2: integer;       //PM-25-0030
  O_LedSG: integer;       //PM-25-0030
  O_MotorStart: integer;  //PM-25-0030

  //EB-0796-PLC bemenetek
  I_darabKINT: integer;       //PM-25-0030
  I_darabBENT: integer;       //PM-25-0030
  I_CsucsNYITVA: integer;       //PM-25-0030
  I_CsucsZARVA: integer;       //PM-25-0030
  I_MotorPOZ: integer;       //PM-25-0030
  I_darabUlek: integer;       //PM-25-0030
  I_EmOK: integer;       //PM-25-0030
  I_StartG1: integer;       //PM-25-0030
  I_StartG2: integer;       //PM-25-0030    //EB-0976-ban végül kódolvasásra lett cserélve
  I_StopG: integer;       //PM-25-0030
  I_StartCodeRead: integer;  //PM-25-0030

  //EB-0796-Robot bemenetek
  RO_DoorClosed: integer;       //PM-25-0030
  RO_StartMeas_1: integer;       //PM-25-0030
  RO_StartMeas_2: integer;       //PM-25-0030
  RO_StartCalib: integer;       //PM-25-0030
  RO_StartDmcRead: integer;       //PM-25-0030

  //EB-0796-Robot kimenetek
  RI_READY: Integer;       //PM-25-0030
  RI_BUSY: integer;       //PM-25-0030
  RI_WpNotPresent: integer;       //PM-25-0030
  RI_CalNEEDED: integer;       //PM-25-0030
  RI_DmcOK: integer;       //PM-25-0030
  RI_DmcNOK: integer;       //PM-25-0030
  RI_WpOK: integer;       //PM-25-0030
  RI_WpNOK: integer;       //PM-25-0030
  RI_CalOK: integer;       //PM-25-0030
  RI_CalNOK: integer;       //PM-25-0030



 {$I formMain.txt}    //Üzenetek text fileből

resourcestring
  M_00001 = '';

const
  PVer = {$INCLUDE CreateDate.inc};
  HU = 'Hungarian';
  EN = 'English';
  FR = 'French';
  SP = 'Spanish';
  CU = 'Custom';
  GE = 'German';
  CN = 'Chinese';
  cCpk = 0;
  cXa = -1;
  cRa = -2;
  meresszam = 900;



  // {$I PLC_IO.txt}
  LosProjekt = 'see LNG file!!!!';     //#
  EBNr = 'EB0796';
  //SHexagon = 21;//21;  //D18, külső mérés S21-el    //PM-25-0002, kiszedve és létrehozva helyetzte integer változó

  SenTest_N = '123456789012---';    // - = nincs teszt,   err= Sx > -100um
  SenTest_P = '---------------';    // - = nincs teszt    err= Sx < +100um


  RszBox = '"0010267"';

  neutralBGRND : TColor = $00D0B39A;
  neutralFontColor : TColor = $0070543D;
  selectedStartBGRND : TColor = clGreen;
  selectedStartFontColor : TColor = $0070543D;
  selectedStopBGRND : TColor = clMaroon;
  selectedStopFontColor : TColor = $0070543D;

  Piros = $4C4CD4;
  Sarga = $69F6FF;
  Zold = $32A51F;
  Inaktiv = $70543c;
  InaktivFont = $BD9879;
  Feher = clWhite;
  clMouseEnter = $00E4AE88; //$00BC987A;
  clMouseLeave = $00493524; //$;       00FDEADA

  rMert = 15;
  rElt = 16;
  rOk = 17;
  rTend = 18;  //19 is Tendencia

  OnOff: array[0..1] of string = ('Off', 'On');

implementation
{$R *.DFM}

uses
  Unit1, Unit2, DCMIn, FTUnit, unit5, WebHelp, Unit9;

function TfrmMain.SaveLogoutTimes():boolean;     //PM-25-0021
var
  i : integer;
  list : TStringList;
begin
  Result := false;
  try
    list := TStringList.Create();
    for i := 0 to lbLogOutTimes.Items.Count - 1 do list.Add(lbLogOutTimes.Items[i]);
    list.SaveToFile(extractfilepath(application.ExeName) + 'LogOutTimes.ini');
    Result := true;
  finally
    list.Free;
  end;

end;

function TfrmMain.LoadLogoutTimes():boolean;      //PM-25-0021
var
  i : integer;
  SL: TStringList;
begin
  SL := TStringList.Create;

  try
    SL.LoadFromFile(extractfilepath(application.ExeName) + 'LogOutTimes.ini'); // egyszerű betöltés
    for i := 0 to SL.Count - 1 do lbLogOutTimes.Items.Add(SL[i]);
      Result := true;
  except on E: Exception do Result := false;

  end;
  SL.Free;
end;


// Ez a procedúra hívódik meg, ha eljön egy előre beállított óra
procedure TfrmMain.AutoLogout();             //PM-25-0021
begin
  BtnKilep.OnClick(btnKilep);
  ShowMessage('Automatikus kijelentkeztetés.'+#13#13+lblDolgozo.Caption+' kiléptetve.');
end;

// Ez a Timer.OnTimer eseménykezelő
procedure TfrmMain.CheckAutoLogout(Sender: TObject);    //PM-25-0021
var
  CurrentHour: Integer;
  i: Integer;

begin
  CurrentHour := HourOf(Now); // Aktuális óra

  // Csak akkor vizsgáljuk újra, ha óraváltás történt
  if CurrentHour <> LastCheckedHour then
  begin
    LastCheckedHour := CurrentHour;

    for i := 0 to lbLogoutTimes.Items.Count - 1 do
    begin
      if StrToIntDef(lbLogoutTimes.Items[i], -1) = CurrentHour then
      begin
        AutoLogout;
        Break; // csak egyszer hívjuk meg óránként
      end;
    end;
  end;
end;


procedure TfrmMain.SetOEM(OEM: Boolean);
begin
  CheckBox5.Visible := OEM;
  Button18.Visible := OEM;
  btnSLoad.Visible := OEM;
  S_beall.Visible := OEM;
  MeretSeged.Visible := OEM;
  Szerviz.TabVisible := OEM;
  cbCont1min.Visible := OEM;
  cbContMes.Visible := OEM;
  Label67.Visible := false;
  Label88.Visible := false;
  HNSGep3.Visible := false;
  HNSGep4.Visible := false;

end;

procedure TfrmMain.setAutoLogoutParameters();    //PM-25-0021
var
  i : integer;
  date : TDateTime;
  n : Word;

begin
  LoadLogoutTimes();
  n := 0;
  date := Now;
  date := EncodeDate(2000,01,01) + EncodeTime(0, 0, 0, 0);
  tpLogOut.Time:= date;
  tpLogOut.Format := 'HH';

end;

function strToFloatP(s: string): Real;
begin
  try
    Result := strToFloat(StringReplace(s, '.', ',', [rfReplaceAll]));
  except
    Result := 0;
  end;
end;


 // használat: Assert(false, '>>');
procedure OnAssert(const Message, Filename: string; LineNumber: Integer; ErrorAddr: Pointer);
begin
  if (Message[1] = '>') then
  begin
    if (debugform.visible and DebugForm.debugactive.checked) then
    begin

      if (Message[2] = '0') and Debugform.cbAutoClr.Checked then
      begin
        Debugform.memo1.Clear;
        exit;
      end;

      if (Message[2] = '>') and (formMain.assRepLine <> LineNumber) then
      begin
        assRepLine := LineNumber;
        assRep := true;
        Debugform.memo1.Lines.Append(Message + ': ' + Format('Debug event in file "%s" at line %d.       m_seq:%d    Stop_seq:%d    DMC_seq:%d', [ExtractFileName(Filename), LineNumber, m_seq, stop_seq, SRCodeTimer {DMC_seq}]));      //   Filename
        exit;
      end;

      if (Message[2] = '1') then
      begin
        if assRep then
        begin
          Debugform.memo1.Lines.Append(Message + ': ' + Format('Debug event in file "%s" at line %d.       m_seq:%d', [ExtractFileName(Filename), LineNumber, m_seq]));      //   Filename
          assRep := false;
        end;
        exit;
      end;

    end;  //visible
    exit;
  end;

  assOrig(Message, Filename, LineNumber, ErrorAddr);
end;

function TfrmMain.WDog(msec: integer): boolean;
begin
  result := (not WatchDog.checked) or (GetTickCount < (M_Timer + msec));
end;

function TfrmMain.Wait_msec(msec: integer): boolean;
begin
  result := (GetTickCount < (M_Timer + msec));
end;

function TfrmMain.CheckTimer(msec: integer): boolean;
begin
  result := (GetTickCount < (M_Timer + msec));
end;

procedure TfrmMain.StesztClick(Sender: TObject);
begin
  ElhuzasTest;
  lblSenzorTest.Caption := EList;

end;

function TfrmMain.ElhuzasTest: boolean;    //ok,Nok
var
  s: integer;
  ST: ansistring;
  r2: boolean;
begin
// negatív elhúzás
  ST := VTM_File.ReadString('SensorCheck', 'Negative', '?');
  if (ST = '?') then
  begin
    VTM_File.WriteString('SensorCheck', 'Negative', SenTest_N);
    ST := SenTest_N;
  end;

  EList := '';
  Result := false;

  for s := 1 to Length(ST) - 1 do
    if IsCharAlphaNumericA(ST[s]) and (micron[s] > -SensorPLimit) then   //-100
    begin
      if not result then
        EList := 'SErr(>-' + inttostr(SensorPLimit) + '):S';           //  100
      result := True;
      EList := EList + inttostr(s) + ',';
    end;


//pozitiv elhúzás
  ST := VTM_File.ReadString('SensorCheck', 'Positive', '?');
  if (ST = '?') then
  begin
    VTM_File.WriteString('SensorCheck', 'Positive', SenTest_P);
    ST := SenTest_P;
  end;
  r2 := false;
  for s := 1 to Length(ST) - 1 do
    if IsCharAlphaNumericA(ST[s]) and (micron[s] < SensorPLimit) then     //100
    begin
      if not r2 then
        EList := Elist + '  SErr(<+' + inttostr(SensorPLimit) + '):S';         //100
      r2 := True;
      EList := EList + inttostr(s) + ',';
    end;
  Result := not (Result or r2);
  if Result then
    EList := 'Szensor elhúzás: OK';

end;

procedure TfrmMain.clickElhuzasteszt(Sender: TObject);
begin
  Memo2.lines.Append(EList);
  ElhuzasTest;
  Memo2.lines.Append(EList);
end;

procedure TfrmMain.cbDebug2secClick(Sender: TObject);
begin
  if cbDebug2sec.Checked then
  begin
    DebugTimer := TX_Timer.Interval;
    TX_Timer.Interval := 2000;
  end
  else if DebugTimer > 40 then
    TX_Timer.Interval := DebugTimer
  else
    DebugTimer := 75;
end;

procedure TfrmMain.cbDebugClick(Sender: TObject);
begin
  assRepLine := 0;
  assRep := true;
  debugform.visible := cbdebug.checked;
  NDebug := not cbdebug.checked;

  if cbdebug.checked then
    AssertErrorProc := OnAssert
  else
    AssertErrorProc := assOrig;
end;

procedure TfrmMain.debugListMseq(mseq: integer);
begin
  if DebugForm.cbStopLog.checked then exit;
  DebugForm.memoMseq.Lines.Add(DateTimeToStr(now)+': '+IntToStr(getMseq()) )
end;

procedure TfrmMain.SetTComp;
var
  Dtemp: real;
begin
    //22.06.20 hőkompenzálás
  Dtemp := 0;
  FTForm.formulas[9, 5] := 'Alfa:';
  FTForm.formulas[9, 6] := 'DeltaTemp:';
  FTForm.formulas[9, 7] := 'EtalonTemp:';
  FTForm.formulas[9, 8] := 'W.pieceTemp:';

  if TMPLogOnly.Checked then
    FTForm.formulas[10, 5] := '000'
  else
    FTForm.formulas[10, 5] := ReplaceStr(edtHKAlfa.Text, '.', ',');  //külső adatok J5 oszlop: alfa

  FTForm.formulas[10, 6] := '0';
  FTForm.formulas[10, 7] := '20';
  FTForm.formulas[10, 8] := '20';

  if HKbox.Visible and not (k_seq = 1) then
  try
    Dtemp := strToFloatP(edtDarabC.Text) - strToFloatP(edtEtalonC.Text);
    FTForm.formulas[10, 6] := formatFloat('0.00', Dtemp);
            //23.01.05.
    FTForm.formulas[10, 7] := formatFloat('0.00', strToFloatP(edtEtalonC.Text));
    FTForm.formulas[10, 8] := formatFloat('0.00', strToFloatP(edtDarabC.Text));
  except
  end;

end;

procedure TfrmMain.settempClk(Sender: TObject);
begin
  settcomp;
  FTForm.Eval;
end;

procedure TfrmMain.SetETablaCW(cw: integer);
begin
  etabla.ColWidths[6] := cw; //eatlon
  etabla.ColWidths[7] := cw; //Korreláció??

  etabla.ColWidths[19] := cw; //
  etabla.ColWidths[20] := cw; //
  etabla.ColWidths[21] := cw; //
  etabla.ColWidths[22] := cw; //
  etabla.ColWidths[23] := cw; //
  etabla.ColWidths[24] := cw; //

end;

procedure TfrmMain.RefCalDisp;
var
  r: integer;
begin
  lblKalib.Caption := misc('M0119', M0119) + inttostr(kalibralni); //#  'Kalib:' //kalibrálásig idő ellenőrzés;
  r := 3;

  if cbKPerc.Checked then
  begin
    r := round((KalibralniMost - Now) * 1440);  //maradék perc
    if r > 0 then
      lblKalib.Caption := lblKalib.Caption + 'pcs/' + IntToStr(r) + 'min';
  end;

  if (Kalibralni > 0) and (r > 0) then
    lblKalib.Color := Zold
  else
  begin
    lblKalib.Color := piros;
    cbContMes.Checked := false;
    cbCont1min.Checked := false;
  end;

  Kozel_a_kalib := ((Kalibralni < 3) or (r < 3))

end;



//******************************************************
//*******************  PPM EB0748 PLC  *****************
//******************************************************


procedure TfrmMain.KezimeresD18(Start: Boolean);
var
i:integer;
begin
  if SHexagon <1 then exit;
  //Innentől végig ki volt kommentelve amikor "ki volt véve a D18"

  i:=50;  //kb 4 sec előkésleltetés
  if D18Cnt <1 then
      begin
        MeretTorles(nil);
        SetUzenet('D18 mérése hexagonnal!!', Sarga);
        D18Cnt := 1;
        D18Hexagon := 0;
        D18Merve.Visible := false;
        exit;
      end;

   SetUzenet('D18 mérése hexagonnal: '+IntToStr(i+10-D18Cnt), Sarga);


  if D18Cnt<i then
    begin
      Inc(D18Cnt);      //késleltetés
      exit;
    end;

  if D18Cnt< (i+10) then
       begin
        D18Hexagon := D18Hexagon + RX_puff.LVDT[SHexagon];// micron[];  //D18 Szenzor
        Inc(D18Cnt);
        exit;
      end;

  D18Hexagon := D18Hexagon / 10;

  //if OEM then ShowMessage('D18:'+FormatFloat('0.01', D18Hexagon/100));

  D18Merve.Visible := true;
  SetUzenet('D18 mérésre kész! Indíthatod a mérést.', clskyblue);
  D18Cnt:=0;
  KMeretTimer:=KMeretMax  * (1000 div TX_Timer.Interval);

end;



procedure TfrmMain.FormsInit;
begin

  ControllPage2.TabVisible := false;
  ServiceControll.ActivePage := ControllPage1;

  grpFOG1COM.Visible := false;
  grpFOG2COM.Visible := false;
  grpJRKMotor.Visible := false;
  totman.Visible := false;
//    btnLefujasBE.Visible:=false;
//    btnLefujasKI.Visible:=false;
//
//    Button16.Visible:=false;
//    Button17.Visible:=false;

  TOTMAN.Visible := false;
  AirgGroup.Visible := false;
  chkLog.Visible := false;


//    btnCsucsZar.Caption:='Mérőfej ELŐRE';
//    btnCsucsNyit.Caption:='HÁTRA';
//    btnDarabBE.Caption:='Tisztítás BE';

  SJ220VanBox.Visible := true;
  //SJ220VanBox.Checked := false;
  //GroupBoxMitutoyo.Visible := false;      //  GBoxMitutoyo
  //ErdessegGroup.Visible := false;

  grpFOG1COM.Visible := false;
  grpFOG2COM.Visible := false;
  grpJRKMotor.Visible := false;
  totman.Visible := false;
//    btnSzenzorElhuzasBE.Visible:=true;
//    btnSzenzorElhuzasKI.Visible:=true;
//    Button16.Visible:=true;         //szenzor rátolás
//    Button17.Visible:=true;
//    Button16.Caption:='Hajtás ZÁR';


end;

procedure TfrmMain.FOGSenTablaInit;
var
  sor: integer;
begin
  if FOG_sen0 > 0 then
    for sor := 1 to FOG_Sens do
      LVDTTabla.Cells[0, FOG_sen0 + sor] := 'FSen#' + IntToStr(sor);      //1 db  opto Fogütés opto szenzor1
end;

//Metrix 2020
procedure TfrmMain.SetUzenet(S: string; bkColor: Tcolor);
var
  originalColor : TColor;
begin
  try
    case k_seq of
      0: s := StringReplace(S, '-ciklusDesc-', 'Alkatrész mérés',[rfReplaceAll, rfIgnoreCase]);
      1: s := StringReplace(S, '-ciklusDesc-', 'Kalibrálás',[rfReplaceAll, rfIgnoreCase]);
      2: s := StringReplace(S, '-ciklusDesc-', 'Alsóminta mérés',[rfReplaceAll, rfIgnoreCase]);
      3: s := StringReplace(S, '-ciklusDesc-', 'Felsőminta mérés',[rfReplaceAll, rfIgnoreCase]);
    end;



    if bkColor = clWhite then bkColor := lblUzenet.Color;
                               
    SaveMess(nil);

    if bkColor = clBlack then
      bkColor := $00493524;  //defaul

    lblUzenet.caption := S;
    pnl_Meas_MsgPanel.Height := lblUzenet.Height;
    pnl_Meas_MsgPanel.Color := bkColor;
    lblUzenet.Color := bkColor;
    if Round((0.30 * GetRValue(bkColor)) + (0.59 * GetGValue(bkColor)) + (0.11 * GetBValue(bkColor))) > 127 then
      lblUzenet.Font.Color := clBlack
    else
      lblUzenet.Font.Color := clWhite;
  except

  end;
end;

function TfrmMain.SetUserLang(Sender: TObject): boolean;
var
  dolg: integer;
  Lang: string;
begin
  Result := false;
  dolg := 1;

  while (not (d_tabla.Cells[1, dolg] = edtUser.text) and (dolg < d_tabla.RowCount + 1)) do
    inc(dolg);         //

  if dolg > d_tabla.RowCount - 1 then
    exit;               //#   'Nincs ilyen dolgozó!'

  Lang := d_tabla.Cells[4, dolg];    //Hungarian [.LNG]
  if Lang = CurrentLNG then
    exit;          //nem változott

  if FileExists(extractFileDir(application.exeName) + '\' + Lang + '.LNG') then
  begin
    CurrentLNG := Lang;
    btnLoadLanguage(btnBelep);  //lang már beállítva
    Result := true;
  end;

end;

procedure TfrmMain.SaveMess(Sender: TObject);
begin
  Last2Args[0] := LastArgs[0];
  Last2Args[1] := LastArgs[1];
  Last2Args[2] := LastArgs[2];
  Last2Args[3] := LastArgs[3];
  Last2Mess := LastMess;
  Last2Def := LastDef;
end;

function MSS(Mess, def: string; const Args: array of string): string; overload;
var
  s: ansistring;
begin

  try
    Result := Format(misc(Mess, def), [Args[0], Args[1]]);
    Result := StringReplace(Result, '\n', #13#10, [rfReplaceAll]);
    //  Result:=s;//StringReplace(s,'\n',#13#10,[rfReplaceAll]);

 // Result:=StringReplace(Format(misc(Mess,def),[Args[0],Args[1]]),'\n',#13#10,[rfReplaceAll]);

    LastMess := Mess;   // mentés fordításhoz
    Lastdef := def;

    LastArgs[0] := Args[0];
    LastArgs[1] := Args[1];
    LastArgs[2] := Args[2];
  except
  end;
end;

function MSS(Mess, def: string): string; overload;
begin
  try
    Result := StringReplace(misc(Mess, def), '\n', #13#10, [rfReplaceAll]);

    LastMess := Mess;   // mentés fordításhoz
    Lastdef := def;
    LastArgs[0] := '';
    LastArgs[1] := '';
    LastArgs[2] := '';
  except
  end;
end;

procedure SMes(const Mess, def: string); overload;
begin
   //Mess fordít
  try
    ShowMessage(misc(Mess, def));
  except
  end;
end;

procedure SMes(const Mess, def: string; const Args: array of const); overload;
begin
   //fordít
 //  ShowMessage(misc(Mess,def,Args));
  try
    ShowMessage(StringReplace(Format(misc(Mess, def), Args), '\n', #13#10, [rfReplaceAll]));
  except
    ;
  end;

end;

function LogNow: string;
begin
  Result := FormatDateTime(misc('M0001', M0001), now); //#   naplo datum    'yyyy.mm.dd hh:mm:ss  ';	//line:1438
end;

function FileNow: string;
begin
  Result := FormatDateTime(misc('M0002', M0002), now); //#   file név dt    'yymmdd_hhmmss';
end;

function SQLNow: string;
begin
  Result := FormatDateTime(misc('M0003', M0003), now); //#   SQL datum      'yyyy-mm-dd hh:mm:ss';	//line:1448
end;

procedure TfrmMain.MSG_T1(Sender: TObject);
begin
  MSG_DLG('M0025', M0025, mtError);
  MSG_DLG('M0050', M0050, mtConfirmation);
  MSG_DLG('M0051', M0051, mtWarning);
  MSG_DLG('M0052', M0052, mtInformation);
end;

procedure TfrmMain.MSG_T2(Sender: TObject);
begin
  if MSG_DLG('M0025', M0025, mtConfirmation) <> mrYes then
    exit;                 //#    'Biztosan törölhető a selejt tábla?'
  MSG_DLG('M0025', M0025, mterror);
end;

procedure TfrmMain.btnAddLogOutTimeClick(Sender: TObject);   //PM-25-0021
var
  h, m, s, ms : Word;
  time : TDateTime;
  strH : String;
begin
  time := tpLogOut.Time;
  DecodeTime(time, h, m, s, ms);
  strH := IntToStr(h);
  if lbLogOutTimes.Items.IndexOf(strH)<0 then
    begin
      lbLogOutTimes.Items.Add(strH);
      SaveLogoutTimes();
    end;
end;


procedure TfrmMain.btnBelepEnter(Sender: TObject);
begin
  BelepAktiv := true;  //bill aktív
  btnBelep.color := $009C7554;
end;

procedure TfrmMain.btnBelepExit(Sender: TObject);
begin
  BelepAktiv := false;  //bill kilép
  btnBelep.color := $0070543C;
end;

function UtkozesKerdes :TModalResult;
begin
   Result:=  MSG_DLG('x','Ütközés veszély!!'+#13
        +'A forgató nincs alaphelyzteben!!'+#13
        +'A darab ki/be műveletet, csak saját felelőségedre folytathatod!'
        +#13+#13
        +'Folytatod?',mtConfirmation);
end;



function MSG_DLG(Msg, msgDef: string; DlgType: TMsgDlgType): TModalResult;
var
  IconID: PWideChar;
  T, L: integer;
begin

  if init then
    exit;

  IconID := IDI_QUESTION;
  with frmMain do
  try
    //Position := poDesktopCenter;
    MSG_Ok.Visible := false;
    MSG_No.Visible := false;
    MSG_Yes.Visible := false;
    MSG_Cancel.Visible := false;
    MSG_Panel.Color := $00EADCD0;
    case DlgType of
      mtWarning:
        begin
          MSGCaption.Caption := misc('M0004', M0004);       //'Figyelmeztetés'
          IconID := IDI_WARNING;
          MSG_Ok.Visible := true;
          LastCap := 'M0004';
          MSG_Panel.Color := Sarga;

        end;
      mtError:
        begin
          MSGCaption.Caption := misc('M0005', M0005);       //'Hiba'
          IconID := IDI_Error;
          MSG_Ok.Visible := true;
          LastCap := 'M0005';
          MSG_Panel.Color := piros;
        end;
      mtInformation:
        begin
          MSGCaption.Caption := misc('M0006', M0006);       //'Információ'
          IconID := IDI_INFORMATION;
          MSG_Ok.Visible := true;
           LastCap := 'M0006';
        end;
      mtConfirmation:
        begin
          MSGCaption.Caption := misc('M0007', M0007);       //'Ellenőrző kérdés'
          IconID := IDI_QUESTION;
          MSG_Yes.Visible := true;
          MSG_No.Visible := true;
          MSG_Panel.Color := Sarga;

          LastCap := 'M0007';
        end;
    end;

    MSGUzenet.Color := MSG_Panel.Color;

    LastDLG := Msg; //fordításhot mentés
    LastDLGDef := msgDef;

    MSGUzenet.Caption := misc(Msg, msgDef); //Msg;
    MSGIMG.Picture.Icon.Handle := LoadIcon(0, IconID);

    MSG_Visible(nil);
    while MSG_Panel.Visible do
      Application.ProcessMessages;
    Result := MSG_Result;

    etabla.Refresh;

  finally

  end;

end;


// ExelTabla méret beolvasás

procedure TfrmMain.CopyRz(Sender: TObject);
begin
  FTForm.formulas[9, 1] := 'Ra';
  FTForm.formulas[9, 2] := 'Rz';
  FTForm.formulas[9, 3] := 'RMax';

  FTForm.formulas[10, 1] := formatFloat('0.000', RaTemp);
  FTForm.formulas[10, 2] := formatFloat('0.000', RzTemp);
  FTForm.formulas[10, 3] := formatFloat('0.000', RMaxTemp);

  RaTemp := 0;
  RzTemp := 0;
  RMaxTemp := 0;

  if Sender = btnCopyRz then
    FTForm.Eval;
end;

procedure TfrmMain.MeretTorles(Sender: TObject);
var
  i, k: integer;
begin
  for i := 1 to Etabla.RowCount - 1 do
    for k := 13 to 18 do
      Etabla.Cells[k, i] := '';

  fillchar(r_puff, SizeOf(r_puff), $0);
  mx := 0;

  fillchar(SFTabla, SizeOf(SFTabla), $0);   //2020.11.26

  sensorError := 0;
  SenErrCnt := 0;    //mérés start hiba törlés

  FCiklus := 0;
  FogErrCnt := 0;                       // előző mérések törlése

  EtalonPanel.Visible := false;
  CiklusIdo := now;
  btnKalibNull.Enabled := false;
  btnStart.Enabled := false;
  ZoldClick := false;
  increment_db(false); //gyakoriság számlálók ellenőrzése
  lblDMC.refresh;
end;

procedure TfrmMain.CopyNomEtalon(Sender: TObject);
var
  i: integer;
  x, Korr: real;
begin
  FTForm.Dec4.Checked := Negytizedes.checked;

  for i := 1 to etabla.Rowcount do
  begin
    try
      x := strToFloatP(etabla.cells[1, i]);
    except
      x := 0;
    end;       //névleges
    FTForm.formulas[4, i] := FormatFloat('0.0000', x);

    try
      x := strToFloatP(etabla.cells[6, i]);
    except
      x := 0;
    end;      //etalon
    try
      Korr := strToFloatP(etabla.cells[7, i]);
    except
      Korr := 0;
    end; //Korreláció

       //23.01.11
    if k_seq = 1 then
      FTForm.formulas[5, i] := FormatFloat('0.0000', x)          //etalon  + 0 (nincskorreláció
    else
      FTForm.formulas[5, i] := FormatFloat('0.0000', x + Korr);     //etalon  + korr


    sgTeszt.cells[1, i] := FTForm.formulas[5, i];

       //try x:=-(strToFloatP(etabla.cells[11,i])+strToFloatP(etabla.cells[12,i]));except x:=0; end;   //-Korr0 -Korr1
  end;

  if k_seq = 1 then
    FTForm.Sheet.Cells[5, 0] := 'Etalon'          //etalon  + 0 kalibrálás
  else
    FTForm.Sheet.Cells[5, 0] := 'Etalon+korr';    //etalon  + korr mérés


  FTForm.Eval;
end;

procedure CopyVals(Sender: TObject);
var
  i: integer;
  Korr, Mert: real;
  fs: string;
begin
  for i := 1 to frmMain.etabla.Rowcount do
  begin

    frmMain.sgTeszt.cells[1, i] := FTForm.Sheet.cells[8, i];
    frmMain.etabla.cells[15, i] := FTForm.Sheet.cells[8, i];

    if not (k_seq = 1) then
    try
           //23.01.11    Korr:=strToFloatP(frmMain.etabla.cells[7,i]);    //Korreláció
           //    Mert:=strToFloatP(frmMain.etabla.cells[15,i])+Korr;

      Mert := strToFloatP(frmMain.etabla.cells[15, i]);

      if frmMain.Negytizedes.checked then
        fs := '%1.4f'//21.03.12. ha nincs névleges akkor abszolútos
      else
        fs := '%1.3f';
      frmMain.etabla.Cells[15, i] := Format(fs, [Mert]);
    except
    end;
  end;

  for i := 1 to frmMain.etabla.Rowcount do
  begin
    frmMain.e_tolt2022(i);
  end;

  case K_seq of
    0:
      frmMain.ETabla.cells[16, 0] := 'eltérés';
    1:
      frmMain.ETabla.cells[16, 0] := 'Et.hiba';  //etalon
    2:
      frmMain.ETabla.cells[16, 0] := 'Vmin.hiba'; //valmin
    3:
      frmMain.ETabla.cells[16, 0] := 'Vmax.hiba';  //valmax
  end;

  try
    frmMain.minosit;
  except
    ;
  end;

  try
    frmMain.etabla.Refresh;
  except
    ;
  end;

end;

procedure TfrmMain.mereseRandom(Sender: TObject);
var
  Sen, Spoz: integer;
  Val: double;
begin

  try
    k_seq := StrToInt(KseqEdit.Text)
  except
  end;      //ma

  mx := 100;
  FTUnit.mx := mx;

  for Sen := 1 to 20 do            //20db LVDT szenzor átadás um-ben
    for Spoz := 1 to mx do
    begin
      SFTabla[Sen, Spoz] := (random - 0.5) / 100; //-5- +5um SFtabla
    end;
  FTForm.MeresTest(nil);

 //  copyVals(nil);
end;

procedure TfrmMain.meresFeldogozas(Sender: TObject);
begin
  FTForm.btnPRG.click;
end;


//Multilang

procedure TfrmMain.btnSaveCurClick(Sender: TObject);
var
  temp: string;
begin
  try
    frmMain.Enabled := false;
    PanelWait.Visible := true;
    PanelWait.Refresh;

    temp := extractFileDir(application.exeName) + '\' + CurrentLNG;

    Label12.Caption := misc('M0018', M0018) + temp; //    'Lang:'+temp;     MSS  //#


    if Sender = btnSave2 then
    begin
      if FileExists(temp) then
        DeleteFile(temp);
      fillLangIni(CurrentLNG);
    end
    else if Sender = btnSaveCur then
    begin
      if FileExists(temp) then
        DeleteFile(temp);
      MemoINI.Lines.SaveToFile(temp, TEncoding.Unicode);      //??
    end;

  finally
    PanelWait.Visible := false;
    frmMain.Enabled := true;
  end;
end;

procedure TfrmMain.btnSaveResClick(Sender: TObject);
begin
  mert_mentesMind(nil);
end;

procedure TfrmMain.btnSetMseqClick(Sender: TObject);
begin
  try
    setMseq(StrToInt(edtMSeq.Text));
  except
    ;
  end;
  edtMSeq.Text := IntToStr(getMseq());
end;

procedure TfrmMain.btnLoadCurClick(Sender: TObject);
var
  props: TStringList;
begin
  CL := loadIni(CurrentLNG);

  if CL <> nil then
  begin
    props := TStringList.create;
    CL.GetStrings(props);
    MemoINI.Lines.Clear;
    MemoINI.Lines := props;
    lblIniLength.Caption := misc('M0019', M0019) + IntToStr(memoINI.Lines.Count);   //#   MSS  'lines:'
  end;

end;


//
//procedure TfrmMain.Button34Click(Sender: TObject);
//begin
//SzRandom.Click;
//end;

procedure TfrmMain.Button34Click(Sender: TObject);
begin
  SFTabla[19, 10] := 0.001;
  SFTabla[19, 20] := 0.01;
  SFTabla[19, 30] := 0.1;

end;

procedure TfrmMain.Button3Click(Sender: TObject);
begin
  if Sender = button3 then
    button3.Caption := misc('M0010', M0010);   //#
  if Sender = button11 then
    button3.Caption := misc('M0010', M0011);   //# KEY, DEFVal

  button3.Caption := misc('M0030', M0030);
end;

procedure TfrmMain.btnImgSP(Sender: TObject);
begin
  btnLoadLanguage(btnSP);
end;

procedure TfrmMain.btnImgDE(Sender: TObject);
begin
  btnLoadLanguage(btnGE);
end;

procedure TfrmMain.btnImgHU(Sender: TObject);
begin
  btnLoadLanguage(btnHU);
end;

procedure TfrmMain.btnImgUS(Sender: TObject);
begin
  btnLoadLanguage(btnEN);
end;

procedure TfrmMain.btnImgUser(Sender: TObject);
begin
  if UserLNG <> '' then
  begin
    btnLoadLanguage(btnUser);
  end
  else
    btnUser.Visible := false;
end;

procedure TfrmMain.btnLoadLanguage(Sender: TObject);
var
  LNG: string;
begin
  if Sender = btnUser then
  begin
    CurrentLNG := userLNG;
    btnUser.Visible := false;
  end
  else
  begin
    if Sender = nil then
    begin
      CurrentLNG := VTM_File.ReadString('Mentes', 'language', EN);

    end
    else if not (Sender = btnBelep) then
    begin
      LNG := EN;
      if Sender = btnHU then
        LNG := HU
      else if Sender = btnEN then
        LNG := EN
      else if Sender = btnSP then
        LNG := SP
      else if Sender = btnGE then
        LNG := GE;
      btnUser.Visible := (Sender <> nil) and (UserLNG <> ''); // not form create

      CurrentLNG := LNG;
    end;
  end;

  Label12.Caption := 'Lang:' + CurrentLNG;

  CL := loadIni(CurrentLNG);
  if CL <> nil then
  begin
    VTM_File.WriteString('Mentes', 'language', CurrentLNG);
    fillProps([FrmMain], CL);
    fillProps([Form5], CL);
    fillProps([Nagyito_ablak], CL);
    fillProps([dialog], CL);
    fillProps([FTForm], CL);
    fillProps([DCMForm], CL);

  end;

  if TempUser = '' then
    edtUser.text := misc('M0132', M0132);  //'Felhasználó';     //#
  if TempPW = '' then
    edtPW.text := misc('M0133', M0133);    //'Jelszó';            //#

  RobotInfoRefresh;
  RefressMSS(Sender = btnUser);
  EColHeader;
  MSGUzenet.Caption := misc(LastDLG, M0000); //DLG refresh
  MSGCaption.Caption := misc(LastCap, M0000);

  lblTitle.Caption := frmMain.Caption + '  ' + PVer;

  PRGVerzio.Caption := misc('M0043', M0043) + '  ' + PVer;

    //Etabla header fordítás
//LNG:=ChangeFileExt(CurrentLNG,'.IO');
//if FileExists(LNG) then LoadPLCIO(LNG);
 //PLCIOFirst:=false;


end;

procedure TfrmMain.btnLocalLogClick(Sender: TObject);
var
  fh: Thandle; //file;
  s: string;
begin
  try
    s := 'TempLog.dat';  //

    if fileexists(s) then
      fh := fileopen(s, fmopenWrite or fmShareDenyNone)
    else
      fh := filecreate(s);

    fileseek(fh, 0, 2);  //append
//    LPMRec.Mx[1]:='001';


    filewrite(fh, LPMRec.Mentve, sizeof(LPMRec));
  finally
    try
      fileclose(fh);
    except
    end;
  end;
end;

procedure TfrmMain.ReadTempLog(Sender: TObject);
var
  fh: Thandle; //file;
  s: string;
  r, p: integer;
begin
  {

  try
    s:='TempLog.dat';  //

    if not fileexists(s) then exit;

    fh:=fileopen(s,fmOpenReadWrite or fmShareDenyNone);
    try r:=StrToInt(Edit2.Text) except  r:=0;end;

    p:=(r-1) * sizeof(LPMRec);

    fileseek(fh,p,0);  //előlről
    fileRead(fh,LPMRec.Mentve,sizeof(LPMRec));

  finally
     try  fileclose(fh); except end;
  end;
    Memo3.Lines.Clear;
    Memo3.Lines.Append(LPMRec.idopont);
    Memo3.Lines.Append(LPMRec.code);
    Memo3.Lines.Append(IntToStr(LPMRec.ok));
    Memo3.Lines.Append(LPMRec.Gep);
    Memo3.Lines.Append(LPMRec.x1);
    Memo3.Lines.Append(LPMRec.x2);
    for r := 1 to 20 do Memo3.Lines.Append(IntToStr(r)+'.'+LPMRec.Mx[r]);
    Memo3.Lines.Append(LPMRec.EOR);

 }

end;



//////////////////////////////////////////////////

procedure TfrmMain.SetupStatusPanel;
var
  w: integer;
begin
  w := 5;
  SetStatusWidth(PLCPanel, w);
  SetStatusWidth(LVDTPanel, w);
  SetStatusWidth(FOGPanel, w);
  SetStatusWidth(TempPanel, w);

  SetStatusWidth(AirgagePanel, w);

  SetStatusWidth(RobotPanel, w);
  SetStatusWidth(DMCPanel, w);
  SetStatusWidth(NyomasPanel, w);

  SetStatusWidth(SJ220Panel, w);
  SetStatusWidth(LPMPanel, w);
  PathPanel.Left := w;

  StatusPanel.Width := w + PathPanel.Width + 5;

  StatusPanel.Left := St2Panel.Left - StatusPanel.Width;

end;

procedure TfrmMain.SetStatusWidth(sender: TPanel; var w: integer);
begin
  sender.Left := w;
  if sender.Visible then
    w := w + sender.Width + 5;

end;

procedure TfrmMain.RobotInfoRefresh;
begin

  btnRobotBe.Glyph := nil;
  btnRobotKi.Glyph := nil;

  {$IFNDEF SP_LowCover_EB0690}
  btnRobotBe.Enabled := not Robotmod;
  {$endif}

  btnRobotKi.Enabled := Robotmod;

  if Robotmod then
  begin
    RobotImages.GetBitmap(1, btnRobotBe.Glyph);
    RobotImages.GetBitmap(2, btnRobotKi.Glyph);
    UzemPanel.Caption := misc('M0022', M0022);   //   'Robotüzem';       //#

  end
  else
  begin
    RobotImages.GetBitmap(0, btnRobotBe.Glyph);
    RobotImages.GetBitmap(3, btnRobotKi.Glyph);
    UzemPanel.Caption := misc('M0023', M0023);   //   'Operátorüzem';    //#

  end;
end;

function TfrmMain.CheckErros: integer;
begin
  result := 0;
  if PLCPanel.Visible and (PLCPanel.Color = Piros) then
    inc(result);
  if LVDTPanel.Visible and (LVDTPanel.Color = Piros) then
    inc(result);
  if FOGPanel.Visible and (FOGPanel.Color = Piros) then
    inc(result);

  if AirgagePanel.Visible and (AirgagePanel.Color = Piros) then
    inc(result);
  if RobotPanel.Visible and (RobotPanel.Color = Piros) then
    inc(result);
  if DMCPanel.Visible and (DMCPanel.Color = Piros) then
    inc(result);
  if NyomasPanel.Visible and (NyomasPanel.Color = Piros) then
    inc(result);

  if SJ220Panel.Visible and (SJ220Panel.Color = Piros) then
    inc(result);
  if LPMPanel.Visible and (LPMPanel.Color = Piros) then
    inc(result);
  if PathPanel.Visible and (PathPanel.Color = Piros) then
    inc(result);

//  StatusPanel.Visible := (result > 0) or KapcsNOK.Visible;
//StatusPanel.Visible := TRUE;

end;

procedure TfrmMain.LoadFonts;
var
  MyResStream: TResourceStream;
  restart: boolean;
begin
  restart := false;

  if not fileexists('OpenSans.ttf') then
  try
    restart := true;
    MyResStream := TResourceStream.Create(hInstance, 'FONT1', 'RT_FONT');
    MyResStream.SavetoFile('OpenSans.ttf');
       //   AddFontResource(PChar('OpenSans.ttf'));

  finally
    MyResStream.Free;
  end;

  if not fileexists('OpenSansSemibold.ttf') then
  try
    restart := true;
    MyResStream := TResourceStream.Create(hInstance, 'FONT2', 'RT_FONT');
    MyResStream.SavetoFile('OpenSansSemibold.ttf');
      //    AddFontResource(PChar('OpenSansSemibold.ttf'));
  finally
    MyResStream.Free;
  end;

  if not fileexists('Siemens.ttf') then
  try
    restart := true;
    MyResStream := TResourceStream.Create(hInstance, 'FONT3', 'RT_FONT');
    MyResStream.SavetoFile('Siemens.ttf');
      //    AddFontResource(PChar('Siemens.ttf'));
  finally
    MyResStream.Free;
  end;

  if restart then
  begin
    ShowMessage('Fonts is installed.' + #$0d + 'Restart the program!');
    ShellExecute(Handle, nil, PChar(Application.ExeName), nil, nil, SW_SHOWNORMAL);
    Application.Terminate; // or, if this is the main form, simply Close;
  end;



//  AddFontResource(PChar('OpenSans.ttf'));         SendMessage(HWND_BROADCAST,WM_FONTCHANGE,0,0);
//  AddFontResource(PChar('OpenSansSemibold.ttf')); AddFontResource(PChar('OpenSansSemibold.ttf'));
//  AddFontResource(PChar('Siemens.ttf'));          AddFontResource(PChar('OpenSansSemibold.ttf'));


end;

procedure TfrmMain.RemoveFonts;
begin
  try
    RemoveFontResource(PChar('OpenSans.ttf'));
    SendMessage(HWND_BROADCAST, WM_FONTCHANGE, 0, 0);
    RemoveFontResource(PChar('OpenSansSemibold.ttf'));
    SendMessage(HWND_BROADCAST, WM_FONTCHANGE, 0, 0);
    RemoveFontResource(PChar('Siemens.ttf'));
    SendMessage(HWND_BROADCAST, WM_FONTCHANGE, 0, 0);
  finally

  end;
end;


//Metrix*********************************************

procedure TfrmMain.fejlec;
var
  s, s2: string;
  p: integer;
begin

  s := VTM_File.ReadString('Valtozok', 'ProgramHDR', '');
  if not (s = '') then
    s2 := s + ' ' + MidStr(LosProjekt, pos('[', LosProjekt), 1000)
  else
    s2 := LosProjekt; // +'  '+PVer;


  p := Pos(']', s2);
  if (p > 0) and not (VTM_File.ReadString('Valtozok', 'SNr', '') = '') then
    s2 := leftStr(s2, p - 1) + '/SNr:' + VTM_File.Readstring('Valtozok', 'SNr', '') + midstr(s2, p, 100);

  frmMain.Caption := s2;
//  StringReplace(s2,'(C)','',[rfReplaceAll]);

  lblTitle.Caption := frmMain.Caption;

end;

procedure TfrmMain.sgTesztDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
begin
  sgTeszt.Canvas.FillRect(Rect);
  if (ACol > 0) and (ARow > 0) then
  begin
    SetTextAlign(sgTeszt.Canvas.Handle, TA_RIGHT);
    Rect.Left := Rect.Left + 1;
    Rect.top := Rect.top + 1;
    Rect.bottom := Rect.bottom - 1;
    Rect.Right := Rect.Right - 1;
    sgTeszt.Canvas.TextRect(Rect, Rect.right - 5, Rect.top, sgTeszt.Cells[ACol, ARow]);
  end
  else
  begin
    SetTextAlign(sgTeszt.Canvas.Handle, TA_Left);
    Rect.Left := Rect.Left + 1;
    Rect.top := Rect.top + 1;
    Rect.bottom := Rect.bottom - 1;
    Rect.Right := Rect.Right - 1;
    sgTeszt.Canvas.TextRect(Rect, Rect.Left + 5, Rect.top, sgTeszt.Cells[ACol, ARow]);
  end;

  if gdFocused in State then
    sgTeszt.Canvas.DrawFocusRect(Rect);

end;

//Selejet tároló************************
procedure TfrmMain.SxSTabla(Sender: TObject);
var
  r, c: integer;
  Color: ansichar;
  s: ansistring;
begin
  s := misc('M0024', M0024); //   'Gép?';     //#
  if AktCNC = 1 then
    s := HNSGep1.Text;
  if AktCNC = 2 then
    s := HNSGep2.Text;
  if AktCNC = 3 then
    s := HNSGep3.Text;
  if AktCNC = 4 then
    s := HNSGep4.Text;

  if (Sender = button75) then
    s := s + #$0d + edit5.Text
  else
    s := s + #$0d + DMC;

  try
    if (pos('/', s) > 0) then
      s[pos('/', s)] := #$0d;
  except
    ;
  end;

  c := 20;
  while c > 2 do
  begin
    for r := 1 to STabla.RowCount - 1 do
    begin
      STabla.Cells[c, r] := STabla.Cells[c - 2, r]; //méret
      STabla.Cells[c - 1, r] := STabla.Cells[c - 3, r]; //szín
    end;
    c := c - 2;
  end;

  STabla.Cells[1, 1] := s;      //DCM

  for r := 1 to ETabla.RowCount - 1 do
  begin
    STabla.Cells[1, r + 1] := ETabla.Cells[15, r]; //méret
    STabla.Cells[2, r + 1] := ETabla.Cells[17, r]; //szín
  end;

  stabla.SaveToFile('STabla.dat');
end;

procedure TfrmMain.LoadSTabla(Sender: TObject);
begin
  try
    Stabla.Clear;
    Stabla.LoadFromFile(eleresi_ut + 'STabla.dat');
    InitStabla(nil);     //fejléc init
  except
    ;
    InitStabla(Sender);  //mindent adatot töröl
  end;
  STabla.Refresh;
end;


//PPM LPMSys méret név csere
procedure TfrmMain.LPMSys_MInit(Sender: TObject);
var
i:integer;
k:string;
begin
 with MValue do
 begin
    Strings.Clear;
    for i := 1 to 50 do
    InsertRow('M'+IntToStr(i),'M'+IntToStr(i),True);
 end;
end;

procedure TfrmMain.LPMSys_MLoad(Sender: TObject);
begin
 if FileExists(rajzszam.text+'_LPMS_MN.txt') then
 begin
    MValue.Strings.Clear;
    MValue.Strings.LoadFromFile(rajzszam.text+'_LPMS_MN.txt');
 end else
  begin
    LPMSys_MInit(nil);
    ShowMessage('A '+rajzszam.text+'_LPMS_MN.txt fájl nem létezik!!');
  end;
end;

procedure TfrmMain.LPMSys_MSave(Sender: TObject);
begin
  try
    MValue.Strings.SaveToFile(rajzszam.text+'_LPMS_MN.txt');
  finally end;
end;
/////////////////////////


procedure TfrmMain.LTH_Kodcsre_Exit(Sender: TObject);
begin
  VTM_File.WriteString('Valtozok', rajzszam.text + '_RegiKod', LTH_regi_kod.text);
  VTM_File.WriteString('Valtozok', rajzszam.text + '_UjKod', LTH_uj_kod.text);
end;

procedure TfrmMain.DeleteTabla(Sender: TObject);
begin
  if MSG_DLG('M0025', M0025, mtConfirmation) <> mrYes then
    exit;                 //#    'Biztosan törölhető a selejt tábla?'
  STabla.Select;
  Stabla.ClearRect(1, 1, 100, 100);
  InitSTabla(Sender);
  stabla.SaveToFile('STabla.dat');
end;

procedure TfrmMain.DevModeClick(Sender: TObject);
begin
  DevelopBox.Visible := DevMode.Checked;
  Szerviz2.tabvisible := DevMode.Checked;
  MLang_1.tabVisible := DevMode.Checked;
  pnl_Meas_TestPanel.Visible := DevMode.Checked;
end;

procedure TfrmMain.InitStabla(Sender: TObject);
var
  r, c: integer;
begin
  STabla.ColWidths[0] := 150;
  STabla.RowCount := eTabla.RowCount + 1;
  Stabla.ColCount := 21;

  c := 1;
  r := 1;
  for c := 1 to 20 do
  begin
    if odd(c) then
    begin
      STabla.Cells[c, 0] := misc('M0026', M0026) + inttostr(r);   //#   'Selejt '
      STabla.ColWidths[c] := 110;
      inc(r);
    end
    else
    begin
      STabla.Cells[c, 0] := '';  //szín oszlop
      STabla.ColWidths[c] := 0;
    end;
  end;

  STabla.Cells[0, 1] := 'NC' + #$0d + 'DMC';
  STabla.RowHeights[1] := 80;


  //2020.10.19
  for r := 1 to Stabla.RowCount - 2 do
  begin
    STabla.Cells[0, r + 1] := eTabla.Cells[0, r]; //méretek átmásolása
    if (leftstr(Stabla.cells[0, r + 1], 1) = '!') or (leftstr(Stabla.cells[0, r + 1], 1) = '/') or (leftstr(Stabla.cells[0, r + 1], 1) = '#') then
      Stabla.RowHeights[r + 1] := 0
    else
      Stabla.RowHeights[r + 1] := ETablah;
  end;

  stabla.SaveToFile('Stabla.dat');

end;

procedure TfrmMain.STablaGetCellColor(Sender: TObject; ARow, ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if (ARow < 1) or (ACol < 1) then
  begin
    ABrush.Color := $00D0B59B;
    exit;
  end;

  if (ARow < 2) or (ACol < 1) or (Stabla.Cells[ACol, ARow] = '') then
    exit;
  if odd(ACol) then
  begin
    ABrush.Color := Piros;
    if Stabla.Cells[ACol + 1, ARow] = '' then
      ABrush.Color := Zold
    else if Stabla.Cells[ACol + 1, ARow] = '0' then
      ABrush.Color := Zold
    else if Stabla.Cells[ACol + 1, ARow] = '1' then
      ABrush.Color := clYellow; // else abrush.Color:=Piros;
  end;
end;

//******************************************************************************
//******************************************************************************
//******************************************************************************
//******************************************************************************
//******************************************************************************

//LPMSys MySql *****************************************************************

procedure TfrmMain.MyRefresh(Sender: TObject);
begin
  audilog1.Refresh;
  AudiLog1.RecNo := 1;
end;

procedure TfrmMain.MySQL_SaveClick(Sender: TObject);
begin

  if init then exit;

  RszKey := 'Par_' + lblPN.Caption;   //2024.12.02.

  VTM_File.WriteString('SQL', 'Host', HostEdit.Text);
  VTM_File.WriteString('SQL', 'User', UserEdit.Text);
  VTM_File.WriteString('SQL', 'PW', PasswordEdit.Text);
  VTM_File.WriteString('SQL', 'Database', databaseEdit.Text);

  VTM_File.WriteString(RszKey, 'Table_OP1', NaploTablaedit_OP1.Text);    //'SQL'>>RszKey     //2024.12.02.
  VTM_File.WriteString(RszKey, 'Table_OP2', NaploTablaedit_OP2.Text);    //'SQL'
  VTM_File.WriteString(RszKey, 'Table_OP3', NaploTablaedit_OP3.Text);    //'SQL'
  VTM_File.WriteString(RszKey, 'Table_OP4', NaploTablaedit_OP4.Text);    //'SQL'


  VTM_File.WriteString('SQL', 'Table_LIMIT', NaploLIMIT.Text);        //17.04.16

  VTM_File.WriteString('SQL', 'Connect Time out', CTOut.Text);
  VTM_File.writebool('SQL', 'MySQL_Eng', MySQL_Eng.checked);
  LPMPanel.Visible := MySQL_Eng.Checked;

  VTM_File.writebool('SQL', 'MQB2020', MQB2020.checked);
  VTM_File.writebool('SQL', 'RefDimensions', cbRefDimTable.checked);

  VTM_File.writebool('SQL', 'RszTabla', cbRszTabla.checked);      //2024.11.29.


  SetupStatusPanel; //Metrix

end;

procedure TfrmMain.ConnectSQL(Sender: TObject);
begin
                                                      //Dolgozót mindíg aktivál!!
  try
    if AudiConnection.Connected and (Sender = nil) then
      exit;     //connect ha kell egyébbként csak ellenőriz

    AudiConnection.Connected := false;
    AudiConnection.LoginPrompt := False; //dont ask for the login parameters

    if length(HostEdit.Text) > 0 then
      AudiConnection.Server := HostEdit.Text;
    if length(DataBaseEdit.Text) > 0 then
      AudiConnection.Database := DataBaseEdit.Text;

    if length(UserEdit.Text) > 0 then
      AudiConnection.Username := UserEdit.Text;
    AudiConnection.Password := PasswordEdit.text;

    try
      AudiConnection.ConnectionTimeout := strtoint(CTOut.Text);
    except
      ;
    end;

    SQLTabla:=NaploTablaedit_OP1.Text;
    if cbRszTabla.Checked then SQLTabla:=lblPN.Caption+'_'+ SQLTabla;
    grAktTabla.Caption:=SQLTabla;


    AudiLog1.SQL.Clear;
    AudiLog1.SQL.Append('SELECT * FROM ' +SQLTabla  + ' order by id desc ' + NaploLIMIT.Text);

    AudiConnection.Connected := true;

    if Sender = btnDatabaseSave then
    begin

      VTM_File.WriteString('SQL', 'Host', HostEdit.Text);
      VTM_File.WriteString('SQL', 'User', UserEdit.Text);
      VTM_File.WriteString('SQL', 'PW', PasswordEdit.Text);
      VTM_File.WriteString('SQL', 'Database', DatabaseEdit.Text);

      VTM_File.WriteString(RszKey, 'Table_OP1', NaploTablaedit_OP1.Text);    //'SQL'>>RszKey     //2024.12.02.
      VTM_File.WriteString(RszKey, 'Table_OP2', NaploTablaedit_OP2.Text);    //'SQL'
      VTM_File.WriteString(RszKey, 'Table_OP3', NaploTablaedit_OP3.Text);    //'SQL'
      VTM_File.WriteString(RszKey, 'Table_OP4', NaploTablaedit_OP4.Text);    //'SQL'




      VTM_File.WriteString('SQL', 'Connect Time out', CTOut.Text);
    end;

    if AudiConnection.Connected and not AudiLog1.active then
      AudiLog1.Active := true;

    if audilog1.Active then
    try
      t_CRDBGrid.Columns.Items[0].Width := 60;
      t_CRDBGrid.Columns.Items[2].Width := 200;
      t_CRDBGrid.Columns.Items[3].Width := 30;
    finally
    end;

  finally
        //ConnectPanel.Visible:=false;
    LConn.Visible := not AudiConnection.Connected;
  end;

end;

procedure TfrmMain.ConnectSQLDisconnect(Sender: TObject);
begin
  AudiConnection.Connected := false;
end;

procedure TfrmMain.CreateLogTable_t16(Sender: TObject);
var
  str: TStringList;
  //tabla,
  Mx: string;
  i, rn: integer;
begin
  if not AudiConnection.Connected then
  begin
    SMes('M0030', M0030);       //#  'Az adatbázis nincs kapcsolva!'
    exit;
  end;

  SQLTabla := NaploTablaedit_OP1.Text;
  if Sender = BtnTablaOP2 then SQLTabla := NaploTablaedit_OP2.Text;
  if Sender = BtnTablaOP3 then SQLTabla := NaploTablaedit_OP3.Text;
  if Sender = BtnTablaOP4 then SQLTabla := NaploTablaedit_OP4.Text;

  if cbRszTabla.Checked then SQLTabla:=lblPN.Caption+'_'+SQLTabla;    //2024.11.29.

  grAktTabla.Caption:=SQLTabla;



  str := TStringList.Create;
  AudiConnection.GetTableNames(str);
  if str.IndexOf(SQLTabla) <> -1 then
  begin
    SMes('M0031', M0031, [SQLTabla]); //    'A mérésnapló '+tabla+' tábla már létezik!'); //#
    str.Free;
    exit;
  end;


  str.Free;


  Mx := '';
  rn := 30;

  for i := 1 to rn do
    Mx := Mx + '`M' + inttostr(i) + '` varchar(8) DEFAULT NULL,';

  MyCommand1.SQL.Clear;
  MyCommand1.Connection := AudiConnection;

  MyCommand1.SQL.add('CREATE TABLE  IF NOT EXISTS `' + databaseEdit.text + '`.`' + SQLTabla + '`(' +
'`id` int(10) unsigned NOT NULL AUTO_INCREMENT,' + '`idopont` datetime DEFAULT NULL,' + '`code` varchar(20) DEFAULT NULL,' +       //////20
  '`ok` int(11) DEFAULT NULL,' + '`Gep` varchar(10) DEFAULT NULL,' + '`x1` varchar(8) DEFAULT NULL,' + '`x2` varchar(8) DEFAULT NULL,' + Mx +                                //Méretmezők száma
  'PRIMARY KEY (`id`)' + ') ENGINE=InnoDB AUTO_INCREMENT=16 DEFAULT CHARSET=latin1;');

  MyCommand1.Execute;

  grAktTabla.Caption := 'LPMSys tábla:' + SQLTabla;        //#
  AudiLog1.SQL.Clear;
  AudiLog1.SQL.Append('SELECT * FROM ' + SQLTabla + ' order by id desc ' + NaploLIMIT.Text); //17.04.16.
  AudiLog1.Active := True;
end;


procedure TfrmMain.CRelativeClick(Sender: TObject);
begin
  CRelClick := true;
end;

procedure TfrmMain.APrb_t16(Sender: TObject);
begin
  AudiNaplo_t16(DCM_teszt.Text, AudiECode);

end;

procedure TfrmMain.AudiConnectionAfterConnect(Sender: TObject);
begin
  LPMPanel.color := Zold;
end;

procedure TfrmMain.AudiConnectionAfterDisconnect(Sender: TObject);
begin
  LPMPanel.color := Piros;
end;

procedure TfrmMain.AudiConnectionConnectionLost(Sender: TObject; Component: TComponent; ConnLostCause: TConnLostCause; var RetryMode: TRetryMode);
begin
  LConn.Visible := true;
  RetryMode := rmReconnectExecute;
  inc(AreconnCnt);
  LConn.Caption := IntToStr(AreconnCnt);
end;



//PPM formátum
procedure TfrmMain.AudiNaplo_t16(Part:String;ECode:integer);
var
m,M_utes,M2020,e,sn:integer;
s,Gep:ansistring;
Dt,meret:string;
begin
 try
//   Part:=ReplaceStr(Part,'/','-');
   Part:=ReplaceStr(Part,'-','/');


   sn:= etabla.RowCount-1;

   if (sn+7)>AudiLog1.FieldCount then
      begin
          MessageDlg((MSS('M0187',M0187)+intToStr(sn)),mtError,[mbOK],0);     //LPMSyS konfigurációs hiba

      end;
   //frissít
   gep:='xCNC';
   if AktCNC=1 then gep:=HNSGep1.text;
   if AktCNC=2 then gep:=HNSGep2.text;
   if AktCNC=3 then gep:=HNSGep3.text;
   if AktCNC=4 then gep:=HNSGep4.text;

   Dt:=FormatDateTime('yyyy-mm-dd hh:mm:ss',now);

   LPMRec.Mentve:=false;
   LPMRec.code:=Part;
   LPMRec.idopont:=dt;
   LPMRec.ok:=ECode;
   LPMRec.x1:=ScanTime;
   LPMRec.x2:=Akt_dolgkod;
   LPMRec.Gep:=gep;

   M2020:=1;
   for m := 1 to sn do   //  etabla.RowCount - 1
      if (etabla.RowHeights[m] >0) and (etabla.cells[15,m]<>'') and (etabla.cells[19,m]='N')   then    //PM-25-0029
        begin
          try
            if MQB2020.checked then
              begin
              LPMRec.Mx[M2020]:=ReplaceStr(etabla.cells[15,m],',','.'); //mért érték

              inc(M2020); //M2  selejt
              try e:=strtoint(etabla.Cells[17,m]); except;e:=0;end;           //színkód
              if e<2 then e:=0 else e:=1;  //>1 selejt
              LPMRec.Mx[M2020]:= inttostr(e);// selejt
              inc(M2020);
              end
            else
              begin
                LPMRec.Mx[(m+M_utes)]:= ReplaceStr(etabla.cells[15,m],',','.'); //régi formátum
            end;
          except;end;
        end;



    LPMRec.EOR:='<<'+#$0d +#$0a;

    btnLocalLogClick(nil);

   //-----------------------------------------

   SQLwdt:=GetTickCount+60000;       //16.03.14. max 1 percenként frissít ha nem volt művelet

   if not AudiConnection.Connected then AudiConnection.Connected:=true;

   if AudiConnection.Connected  and not AudiLog1.active then
        begin
            AudiLog1.Active:=true;
            sleep(5000);
            audilog1.Refresh;
            AudiLog1.RecNo:=1;
        end;


   if AudiLog1.Active then
     begin
            AudiLog1.FilterSQL := 'code like '+ quotedstr(Part);

            if AudiLog1.RecordCount=0 then
                begin  //append
                    AudiLog1.Append;
                    AudiLog1.FieldValues['code']:=Part;
                end
                else begin  //edit
                    AudiLog1.Edit;
                end;

            AudiLog1.FieldValues['idopont']:=dt;//FormatDateTime('yyyy-mm-dd hh:mm:ss',now);

            AudiLog1.FieldValues['ok']:=ECode;
            AudiLog1.FieldValues['x1']:=ScanTime;
            AudiLog1.FieldValues['x2']:=Akt_dolgkod;

            AudiLog1.FieldValues['Gep']:=gep;//%!!Gep.text;

            M_utes:=0;

            M2020:=1;
            for m := 1 to sn do   //  etabla.RowCount - 1

                  if (etabla.RowHeights[m] >0) and (etabla.cells[15,m]<>'') and (etabla.cells[19,m]='N')  then    //Csak látható sor és ha a jellemző nincs karanténban, ezt tesztelni kell majd Dummy környezetben.
                  //if (etabla.RowHeights[m] >0) and (etabla.cells[15,m]<>'')  then           //Csak látható sor
                    begin                 //PM-25-0029
                      try
                            meret:=etabla.cells[15,m];
                            meret:=ReplaceStr(meret,',','.');

                            if MQB2020.checked then begin          //MQB 2020 formátum  Mx Ms, Mx+1

                            //AudiLog1.FieldValues['M'+inttostr(M2020)]:= meret;//etabla.cells[15,m]; //mért érték

                            //PPM 2024.02.16. mezőnévek csere
                            AudiLog1.FieldValues[MValue.Values['M'+inttostr(M2020)] ]:= meret;//etabla.cells[15,m]; //mért érték

                            inc(M2020); //M2  selejt
                            try e:=strtoint(etabla.Cells[17,m]); except;e:=0;end;   //színkód
                            if e<2 then e:=0 else e:=1;  //>1 selejt

                            //AudiLog1.FieldValues['M'+inttostr(M2020)]:= inttostr(e);// selejt
                           //PPM 2024.02.16. mezőnévek csere
                            AudiLog1.FieldValues[MValue.Values['M'+inttostr(M2020)]]:= inttostr(e);// selejtmeret;//etabla.cells[15,m]; //mért érték


                            inc(M2020);
                          end
                          else
                          begin
                            //AudiLog1.FieldValues['M'+inttostr(m+M_utes)]:= meret;//etabla.cells[15,m];  //régi formátum
                            //PPM 2024.02.16. mezőnévek csere
                            AudiLog1.FieldValues[MValue.Values['M'+inttostr(m+M_utes)]]:= meret; //etabla.cells[15,m];  //régi formátum
                          end;
                      except;end;
                    end;


            AudiLog1.Post;

            AudiLog1.FilterSQL := '';

    end;
except;end;
end;





procedure TfrmMain.HNSSaveIni(Sender: TObject);
var
  s: string;
begin
  VTM_File.WriteString(s, 'Gyartosor', HNSSor.text);
  VTM_File.WriteString(s, 'Gep1', HNSGep1.text);
  VTM_File.WriteString(s, 'Gep2', HNSGep2.text);
  VTM_File.WriteString(s, 'Gep3', HNSGep3.text);
  VTM_File.WriteString(s, 'Gep4', HNSGep4.text);

  VTM_File.WriteString(s, 'Operacio', HNSOperacio.text);
end;




/////////////////////
/////////////////////
/////////////////////

procedure TfrmMain.nodiag(Sender: TObject);
begin
  imScope.Visible := false;
end;

procedure TfrmMain.NyomasTablaCanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
begin
  CanEdit := cbPtabla.Checked and (ARow > 0) and (ACol < 5);  //fej léc és offset
end;

procedure TfrmMain.NyomasTablaGetCellColor(Sender: TObject; ARow, ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
var
  P: real;
begin
  if (PageControl1.ActivePage <> Tabsensor) then
    exit;
  if (ACol < 1) or (ARow < 1) then
  begin
    ABrush.color := $00EADCD0;
    exit;
  end;

  if ACol = 2 then  //Pmin
  try
    P := strToFloatP(Nyomastabla.Cells[2, ARow]);

    if (P >= PSmin[ARow]) and (P <= PSmax[ARow]) then
      ABrush.color := Zold
    else if abs(P) > 0.2 then
      ABrush.color := Piros    //ha van valamilyen nyomás vagy vákum piros
    else
      ABrush.color := Sarga;
  except
    ;
    ABrush.color := Sarga;
  end;

  if Nagyito1.Checked and (AktTabla = 3) and (ACol = sc) and (ARow = sr) then
    Nagyito_ablak.Label1.Color := ABrush.color;

end;

procedure TfrmMain.NyomasTablaSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  sc := ACol;
  sr := ARow;
  AktTabla := 3;
end;



//PLC IN
function TfrmMain.PLCInp(b: integer): boolean;
begin
//remap array
  Result := false;
  if (b < 1) then exit;   //22.07.06.

  result := (PLCInput and ($1 shl (b - 1))) > 0;
end;

//PLC Output
function TfrmMain.PLCOut(b: integer): boolean;
begin
  Result := false;
  if (b < 1) then exit;

  result := (PLC_OutPut.OutBits and ($1 shl (b - 1))) > 0;
end;



procedure TfrmMain.PLC_Set(b: integer);
begin
  if (b < 1) then exit;   //22.07.06.
  PLC_OutPut.OutBits := PLC_OutPut.OutBits or ($1 shl (b - 1));
end;

procedure TfrmMain.PLC_Reset(b: integer);
begin
  if (b < 1) then exit;   //22.07.06.
  PLC_OutPut.OutBits := PLC_OutPut.OutBits and not ($1 shl (b - 1));
end;


procedure TfrmMain.BitSet(  var I64:UInt64; b: integer);
begin
  if (b < 1) then exit;   //22.07.06.
  I64 := I64 or ($1 shl (b - 1));
end;

procedure TfrmMain.BitReSet(var I64:UInt64; b: integer);
begin
  if (b < 1) then exit;   //22.07.06.
  I64 := I64 and not ($1 shl (b - 1));
end;


procedure TfrmMain.PLCTablaMentes(Sender: TObject);
begin
  btnPLCMentes.Visible := false;
  cbEditPLC.Checked := false;
  if MessageDlg('Biztosan akarod menteni a PLC táblát??', mtConfirmation, [mbyes, mbno], 0) <> mrYes then
    exit;
  POUTGrid.SaveToFile(eleresi_ut + 'PLCOUT.txt');
    //POUTGrid.SaveToFile(eleresi_ut+'POUT_'+EBNr+'.txt');
end;


procedure TfrmMain.pl_TopMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Button = MBLEFT then
  begin
    releaseCapture;
    perform(WM_SYSCOMMAND, $F012, 0);
  end;
end;

procedure TfrmMain.PModulVanSetup(Sender: TObject);
begin
  NyomasPanel.Visible := PModulVan.checked;
  NyomasSzenzorGroup.Visible := PModulVan.checked;
  ;
  if PModulVan.Checked then
  begin
    if fileexists(eleresi_ut + 'PTabla.dat') then
    begin
      NyomasTabla.Clear;
      NyomasTabla.LoadFromFile(eleresi_ut + 'PTabla.dat');
      Nyomastabla.ColCount := 6;
      PTablaMinMax(nil);
    end;
    openNyomas(Sender);
  end;

  if init then
    exit;

  VTM_File.Writebool('Valtozok', 'NyomasModulVan', PModulVan.checked);
  SetupStatusPanel;    //Metrix

end;

procedure TfrmMain.POUTGridClickCell(Sender: TObject; ARow, ACol: Integer);
var
  b: integer;
begin

  if not cbPLCDirect.Checked then
    exit;

  if (ARow = 0) then
  begin
    if ACol = 2 then
      PLC_DirectOut := PLC_DirectOut and $FF00;
    if ACol = 6 then
      PLC_DirectOut := PLC_DirectOut and $00FF;
    POUTGrid.Repaint;
    exit;
  end;

  if (ARow < 1) or (ARow > 8) then
    exit;

  b := 0;
  if ACol = 1 then
    b := ARow;
  if ACol = 5 then
    b := 8 + ARow;
  if b > 0 then
  begin
    PLC_DirectOut := PLC_DirectOut or ($1 shl (b - 1));
    POUTGrid.Repaint;
    exit;
  end;

  if ACol = 2 then
    b := ARow;
  if ACol = 6 then
    b := 8 + ARow;
  if b > 0 then
  begin
    PLC_DirectOut := PLC_DirectOut and not ($1 shl (b - 1));
    POUTGrid.Repaint;
  end;

end;

procedure TfrmMain.POUTGridDrawCell(Sender: TObject; ACol, ARow: Integer; Rect: TRect; State: TGridDrawState);
var
  theColor: TColor;
  BitOn: boolean;
begin

  if (ARow < 1) or (ARow > 8) then
    exit;
  BitOn := true;

  case ACol of
    1, 2:
      BitOn := (PLC_DirectOut and ($1 shl (ARow - 1))) > 0;
    5, 6:
      BitOn := (PLC_DirectOut and ($1 shl (ARow + 8 - 1))) > 0;
  else
    exit;
  end;

//   BitOn:=(PLC_DirectOut and ($1 shl (ARow-1  ))>0);

 //   BitOn:= odd(AroW);//(PLC_DirectOut>0);
 // BitOn:=true;

  theColor := clInfoBk;
  case ACol of
    1, 5:
      if BitOn then
        theColor := $00CDE1CC;        //ON
    2, 6:
      if not BitOn then
        theColor := $00A6A6FF;    //off
  else
    exit;
  end;

  with (Sender as TAdvStringgrid).Canvas do
  begin
    Brush.Color := theColor;
    Brush.Style := bsSolid;
    FillRect(Rect);
    TextRect(Rect, Rect.left + 2, Rect.top + 2, (Sender as TAdvStringgrid).Cells[ACol, ARow]);
  end;
end;

procedure TfrmMain.POUTGridGetCellColor(Sender: TObject; ARow, ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
//if arow<1 then exit;
//case Acol of
//  1,5:  ABrush.color:=$00CDE1CC;
//  2,6:  ABrush.color:=$00A6A6FF;
//end;


end;

procedure TfrmMain.cbPLCDirectClick(Sender: TObject);
begin
  cbEditPLC.Checked := False;
  PLC_DirectOut := 0;

  PLCOutput := 0;
  POUTGrid.Repaint;
end;

procedure TfrmMain.cbEditPLCClick(Sender: TObject);
begin
  btnPLCMentes.Visible := true;

  if cbPLCDirect.Checked then
  begin
    cbPLCDirect.Checked := false;
    cbPLCDirect.Refresh;

  end;
  if cbEditPLC.checked then
    POUTGrid.FixedRows := 1
  else
    POUTGrid.FixedRows := 9;

end;

procedure TfrmMain.cbFOGSenClick(Sender: TObject);
begin

  FOGPanel.Visible := cbFOGSen1.checked;

  grpFOG1COM.Visible := cbFOGSen1.checked;
  grpFOG2COM.Visible := cbFOGSen1.checked;

  FOG1SetupTab.TabVisible := cbFOGSen1.checked;
  FOG2SetupTab.TabVisible := cbFOGSen1.checked;

  SetupStatusPanel;    //Metrix
  if init then
    exit;

  if cbFOGSen1.checked and grpFOG1COM.Visible then
    FOG1Openlick(nil)
  else
    btnCloseFOG1Click(nil);

  if cbFOGSen1.checked and grpFOG2COM.Visible then
    FOG2Openlick(nil)
  else
    btnCloseFOG2Click(nil);

  VTM_File.Writebool('Valtozok', 'FOGUtes', cbFOGSen1.checked);
end;

procedure TfrmMain.MeretSetup(Sender: TObject);
begin
  S_beall.Cells[0, 1] := '-(S1+S2)';   // D1
  S_beall.Cells[0, 2] := '-(S3+S4)';   // D2
  S_beall.Cells[0, 3] := '-(S5+S6)';   // D3
  S_beall.Cells[0, 4] := '-(S7+S8)';   // D4
  S_beall.Cells[0, 5] := '-(S9+S10)';  // D5
  S_beall.Cells[0, 6] := '-(S11+S12)'; // D6

  S_beall.Cells[0, 7] := ' (S15-S13)'; // L1
  S_beall.Cells[0, 8] := ' (S14+S15)'; // L2
  S_beall.Cells[0, 9] := ' (S16-S15)'; // L3
  S_beall.Cells[0, 10] := '-(S17+S15)'; // l4
  S_beall.Cells[0, 11] := ' (S17-S18)'; // L5

  S_beall.Cells[0, 12] := ' (S19)'; // D7

  S_beall.Cells[0, 13] := '';
  S_beall.Cells[0, 14] := '';
  MeretTablaPar(nil);
end;

procedure TfrmMain.MeretTablaPar(Sender: TObject);
var
  c: integer;
begin
  for c := 1 to 14 do
  try
    MeretZ[c] := strToFloatP(S_beall.Cells[2, c]);
  except
    ;
    MeretZ[c] := 0;
  end;
end;


//robot OUT
function TfrmMain.Robot2Inp(b: integer): boolean;
begin
  if RemapRIO then
    b := PLC_RI[b];
  result := RIn.RIO and ($1 shl (b - 1)) > 0;    // uint64 test
end;

procedure TfrmMain.SetR2(b: integer);
begin
  if RemapRIO then
    b := PLC_RO[b];
  ROut.RIO := ROut.RIO or ($1 shl (b - 1));    // uint64 test
end;

procedure TfrmMain.ResetR2(b: integer);
begin
  if RemapRIO then
    b := PLC_RO[b];
  Rout.RIO := Rout.RIO and not (1 shl (b - 1)); // uint64 test
end;

procedure TfrmMain.SaveAktTend(Sender: TObject);
var
  i: integer;
  Fi: file;
  s: ansistring;
begin
  try
    case AktCNC of
      1:
        s := 'Tendencia_' + HNSGep1.Text + '.dat';  //
      2:
        s := 'Tendencia_' + HNSGep2.Text + '.dat';  //
      3:
        s := 'Tendencia_' + HNSGep3.Text + '.dat';  //
      4:
        s := 'Tendencia_' + HNSGep4.Text + '.dat';  //
    end;

    AssignFile(Fi, s);
    if not fileexists(s) then
      RewRite(Fi)
    else
    begin
      reset(Fi);
      truncate(Fi);
    end;
    try
      closefile(Fi);
    except
    end;
    i := FileOpen(s, fmOpenWrite or fmShareDenyNone);
    filewrite(i, tend[1, 1], sizeof(tend));
  finally
    ;
    Fileclose(i);
  end;
end;

procedure TfrmMain.CRDBGrid1CellClick(Column: TColumn);
begin
  if not Dimensions.Active then
    Dimensions.Active := true;
  Dimensions.Refresh;
end;

procedure TfrmMain.SaveDim(Sender: TObject);
var
  id: integer;
  Dt, M, x: string;
begin
  if cbRefDimTable.Visible and cbRefDimTable.checked and MySQL_Eng.Checked and AudiConnection.Connected then
  begin
    Dt := FormatDateTime('yyyy-mm-dd hh:mm:ss', now);
    if not Dimensions.Active then
      Dimensions.Active := true;
    sleep(100);
    x := Dt;

    for id := 1 to etabla.RowCount - 1 do
    try
      M := 'M' + inttostr(id);
      Dimensions.FilterSQL := 'mcol = ' + quotedstr(M);       // WHERE (`id` = '90');

      Dimensions.Refresh;
      Dimensions.RecNo := 1;

      if Dimensions.RecordCount = 0 then
      begin
        Dimensions.Append;
      end
      else
        Dimensions.Edit;  //edit


      Dimensions.FieldValues['mcol'] := M;   //M1..Mxx
      Dimensions.FieldValues['name'] := etabla.cells[0, id];  //neme
      Dimensions.FieldValues['nominal'] := etabla.cells[1, id]; //nominal
      Dimensions.FieldValues['upper'] := etabla.cells[2, id];
      Dimensions.FieldValues['lower'] := etabla.cells[3, id];
      if etabla.cells[19, id] <> 'Y' then
        Dimensions.FieldValues['quarantine'] := '0'
      else
        Dimensions.FieldValues['quarantine'] := '1';
//
      Dimensions.FieldValues['updated'] := Dt;
      Dimensions.Post;
    except
      ;
      Dimensions.RevertRecord;
      ShowMessage('Error to updete ' + M + ' dimension in database!');
    end;
 //  Dimensions.Active:=false;
    Dimensions.FilterSQL := '';       // WHERE (`id` = '90');
    Dimensions.Refresh;
  end;

end;

procedure TfrmMain.SaveEtalLog(Sender: TObject);
var
  s: string;
  f: integer;
begin
  s := 'EtalonLog.dat';
  if FileExists(s) then
    DeleteFile(s);
  f := FileCreate(s);

  filewrite(f, Etalog[0, 1], sizeof(Etalog));
  fileclose(f);
end;

procedure TfrmMain.btnEtalonDigClick(Sender: TObject);
begin
  EtalonPanel.Visible := not EtalonPanel.Visible;
  if EtalonPanel.Visible then
    LoadEtalLog(Sender);

end;

procedure TfrmMain.LoadEtalLog(Sender: TObject);
var
  s: string;
  f: integer;
begin
  s := 'EtalonLog.dat';
  if FileExists(s) then
  begin
    try
      f := fileopen(s, fmopenRead or fmShareDenyNone);
      fileread(f, Etalog[0, 1], sizeof(Etalog));
    finally
      fileclose(f);
    end;
  end;

  EtalLogAppend(nil);  //grafikon rajzolás
end;

procedure TfrmMain.EtalonDisp(Sender: TObject; Shift: TShiftState; X, Y: Integer);
begin
  EPanel.Caption := formatFloat('0.0 um', (90 - Y) / 3);

end;

procedure TfrmMain.EtalLogAppend(Sender: TObject);
var
  p, i, x, y, sor, X0, Y0, d, yd: integer;
  k, mY: real;
begin

  if Sender <> nil then
  begin
    p := Round(Etalog[0, 1]); // 0. sor paraméterek
    inc(p);
    if p > 10 then
      p := 1;
    Etalog[0, 1] := p; // 0. sor paraméterek
    for sor := 1 to etabla.RowCount - 1 do
    try
      Etalog[sor, p] := etabla.CellToReal(16, sor);         //eltérés kalib kor 12
    except
      Etalog[sor, p] := 0.0;
    end;
    SaveEtalLog(Sender);
  end;

  EtalonDiagram.Canvas.FillRect(Rect(0, 0, width, height));

  X0 := 20;
  Y0 := 90;
  sor := 1;
  k := 1000;
  mY := 1.5;
  yd := Round(mY * 10);

  X0 := 20 - 120; //dw;
  EtalonPanel.Height := 190;

  for sor := 1 to (Etabla.RowCount - 1) do
    if (Etabla.Cells[26, sor] = etabla.CheckTrue) then
    begin
      X0 := X0 + 120;

      if X0 > (EtalonPanel.Width - 130) then
      begin
        X0 := 20;
        Y0 := Y0 + 180;
        EtalonPanel.Height := Y0 + 180;
      end;

      with EtalonDiagram do
      begin
        canvas.Pen.Color := clBlack;
        Canvas.TextOut(X0 + 0, Y0 - 85, inttostr(sor) + '.' + etabla.Cells[0, sor]);
        x := X0 - 17;
        y := Y0 - 7;
        canvas.Pen.Color := clBlack;
        Canvas.Font.Size := 8;
        Canvas.TextOut(x, y - 4 * yd, ' 20');
        Canvas.TextOut(x, y - 2 * yd, ' 10');
        Canvas.TextOut(x, y, '  0');
        Canvas.TextOut(x, y + 2 * yd, '-10');
        Canvas.TextOut(x, y + 4 * yd, '-20');
        canvas.Pen.Color := clSkyBlue;
        Canvas.MoveTo(X0, Y0);
        Canvas.LineTo(X0 + 90, Y0);  //0

        d := yd;
         //while d<dy*41 do
        for i := 1 to 2 do
        begin
          canvas.Pen.Color := clSilver;
          Canvas.MoveTo(X0, Y0 - d);
          Canvas.LineTo(X0 + 90, Y0 - d);
          Canvas.MoveTo(X0, Y0 + d);
          Canvas.LineTo(X0 + 90, Y0 + d);
          d := d + yd;
          canvas.Pen.Color := clSkyBlue;
          Canvas.MoveTo(X0, Y0 - d);
          Canvas.LineTo(X0 + 90, Y0 - d);
          Canvas.MoveTo(X0, Y0 + d);
          Canvas.LineTo(X0 + 90, Y0 + d);
          d := d + yd;
        end;

        x := 0;
        while x < 100 do
        begin
          Canvas.MoveTo(X0 + x, Y0 - 4 * yd);
          Canvas.LineTo(X0 + x, Y0 + 4 * yd);           //függőleges vonalak
          x := x + 10;
        end;

        canvas.Pen.Color := clRed;
        Canvas.MoveTo(X0, Y0); //+20

        p := Round(Etalog[0, 1]); // 0. sor paraméterek

        x := X0;
        for i := 1 to 10 do
        try
          y := Y0 - Round(k * Etalog[sor, p]);
          if i = 1 then
            Canvas.MoveTo(x, y)
          else
            Canvas.LineTo(x, y);
          dec(p);
          if p < 1 then
            p := 10;
          x := x + 10;
        except
          ;
        end;

      end; //with image1 printer


    end; //e digram ciklus

  EtalonPanel.Visible := cbEtalonDiagram.Checked;

end;

procedure TfrmMain.SavePLCIO(IOFile: string);
var
  s: ansistring;
  f: integer;
begin
    //Save PLC IO
  if IOFile <> '' then
    s := IOFile
  else
    s := 'PLC_RobotIO_' + rajzszam.Text + '.txt';  //

  if FileExists(s) then
    DeleteFile(s);
  f := FileCreate(s);

  s := 'PLC_OUT:' + #$0d#$0a + Form5.PLC_Out_Box.Items.Text + 'PLC_IN:' + #$0d#$0a + Form5.PLC_Input_Box.Items.Text + 'Robot_OUT:' + #$0d#$0a + Form5.Robot_Out_Box.Items.Text + 'Robot_IN:' + #$0d#$0a + Form5.Robot_Input_Box.Items.Text;

  filewrite(f, s[1], length(s));
  fileclose(f);
end;

procedure TfrmMain.SavePLCIObtn(Sender: TObject);
begin
  SavePLCIO('');
end;

procedure TfrmMain.LoadPLCIObtn(Sender: TObject);
begin
// LoadPLCIO('');
end;

procedure TfrmMain.LoadAktTend(Sender: TObject);
var
  i: integer;
begin
  try

    case AktCNC of
      1:
        i := FileOpen('Tendencia_' + HNSGep1.Text + '.dat', fmOpenRead or fmshareDenyNone);
      2:
        i := FileOpen('Tendencia_' + HNSGep2.Text + '.dat', fmOpenRead or fmshareDenyNone);
      3:
        i := FileOpen('Tendencia_' + HNSGep3.Text + '.dat', fmOpenRead or fmshareDenyNone);
      4:
        i := FileOpen('Tendencia_' + HNSGep4.Text + '.dat', fmOpenRead or fmshareDenyNone);
    end;

    FillChar(tend, sizeof(tend), 0);
    fileread(i, tend[1, 1], sizeof(tend));
  finally
    Fileclose(i);
  end;
  etabla.Refresh;

end;

procedure TfrmMain.sQLConnect(Sender: TObject);
begin
  ADOConn.Connected := false;
  SQLSt.Caption := 'Not connected';
  if length(EditSQLTime.text) < 10 then
    exit; /// ha nincs connect string;


  ADOConn.ConnectionString := EditSQLTime.Text;
  ADOConn.Connected := true;

end;

procedure TfrmMain.sQLDisconnect(Sender: TObject);
begin
  ADOConn.Connected := false;
end;

procedure TfrmMain.SQLGetDate(Sender: TObject);
var
  myDateTime: TDateTime;
  mySystemTime: TSystemTime;
  ms: Dword;
begin
  try
    myDateTime := 0;
    ms := GetTickCount;
    if not ADOConn.Connected then
    begin
      if length(EditSQLTime.text) < 10 then
        exit; /// ha nincs connect string;

      ADOConn.ConnectionString := EditSQLTime.Text;
      ADOConn.Connected := true;
    end;
    if not Query.Active then
      query.Active := true
    else
      Query.Requery();

    lblSQLTime.Caption := Query.FieldValues['COLUMN1'];

    myDateTime := StrToDateTime(lblSQLTime.Caption);
    DateTimeToSystemTime(myDateTime, mySystemTime);

    LblSystemTime.Caption := DateTimeToStr(SystemTimeToDateTime(mySystemTime));

    if myDateTime > 0 then
      SetLocalTime(mySystemTime);
    ms := GetTickCount - ms;
    label60.Caption := 'GET time (ms):' + IntToStr(ms);
  except
    ;
  end;
  //  ADOConn.Connected:=false;

end;


///////////////////////////

procedure TfrmMain.stopCodeReader(Sender: TObject);
var
  x, r, c2: integer;
  c1: Dword;
  sRx, s, cmd: ansistring;
  key: char;
begin
  EtalonID_OK := false;

  DMC := 'NC';           //  xx#
  DMC_OK := True;

  if not MatrixVanBox.Checked then
     exit;   //Kódolvasó VAN
  DMC := '';           //  xx#
  DMC_OK := false;

  setlength(sRx, 100);
  x := SR600.Readbuf(sRx[1], 99);
  setlength(sRx, x);

  try
    cmd := 'LOFF' + #13#10;
    SR600.WriteBuf(cmd[1], length(cmd));    //olvasás stop
    Sleep(20);
    setlength(s, 100);
    r := SR600.Readbuf(s[1], 99);
    setlength(s, r);
  except
    ;
  end;
  if x > 0 then
  begin            //rx feldolgozása
    try
      for r := 1 to length(sRx) do
        if (sRx[r] = #$0d) or (sRx[r] = #$0a) then
          sRx[r] := #$20;
      sRx := Trim(sRx);

      x := length(sRx);

      if x > 1 then //CRLFszűrés
      begin
        DMC := sRx;
        DMC_OK := true;
      end;
    except
      ;
    end;
  end;
  SR600.Readbuf(szemet[1], 99);              //puffre urítés
end;

procedure TfrmMain.DMC_Replace(Sender: TObject);
begin
 //if Sender=button61 then   DMC:='02022-0065-151-0050982-06';

  if (Length(LTH_uj_kod.Text) > 0) or (Length(LTH_regi_kod.Text) > 0) then
  begin
    DMC := StringReplace(DMC, LTH_regi_kod.Text, LTH_uj_kod.Text, []);
    lblDMC.caption := DMC;
  end;
 // if Sender=button61 then Button61.Caption:=dmc;
end;





procedure TfrmMain.SJ220Return();
begin
  SJ220.WriteText('CTRTN'#$0D);
  sleep(20);
  SJStatus := 3;

  lblSJStatus.Caption := SJ220.ReadText; //ok
end;

procedure TfrmMain.StartSR600(Sender: TObject);
var
  cmd: ansistring;
  timer:Cardinal;
//x:integer;
begin
  SargaG := false;  //sárga nyomava nyugta

//  if (m_seq > 1) and (m_seq < 100) and not (Sender = nil) then
//    exit;

  EtalonID_OK := false;
  DMC_OK := false;

  SR600.Readbuf(szemet[1], 99); //szemet

  lblDMC.caption := misc('M0041', M0041);  //'2D olvasás';    //#
  cmd := 'LON' + #13#10;
  try
    SR600.WriteBuf(cmd[1], length(cmd));
  except
    ;
  end;

  DMC := '';
  DMC2.Caption := 'DMC: ';
  DMC2.Color := clMoneyGreen;
  DMC3.Caption := 'DMC: ';
  DMC3.Color := clMoneyGreen;


  if (Sender=Button21)  then
      begin
        timer:=GetTickCount+3000;
        while  ((SR600.ReadBufUsed < 3)and(GetTickCount<timer))do ;
        Sleep(20);
        stopCodeReading(nil);
      end;
end;

procedure TfrmMain.stopCodeReading(Sender: TObject);
begin

    sleep(50);          //

    stopCodeReader(SR600);                //senderDCM beolvasás olvasóból

//  if (not DMC_OK) and (Length(edtLTHSnr.Text) > 0) then
  if ((not DMC_OK) or (DMC='NC')) and (Length(edtManCode.Text) > 0) then
      begin
        DMC := edtManCode.text;
        DMC_OK := True;
      end;
  lblDMC.caption := DMC;
  edtManCode.Text := '';

  DMC2.Caption := 'DMC: ' + DMC;
  DMC3.Caption := 'DMC: ' + DMC;

  DMC2.color :=clYellow; //24.01.19.

end;

procedure TfrmMain.RobotUzemBe(Sender: TObject);
begin
  Robotmod := true;
  RobotInfoRefresh;
//  SetR2(O_RobotMode);
end;

procedure TfrmMain.RobotUzemKi(Sender: TObject);
begin
  Robotmod := false;
  RobotInfoRefresh;
  //btnStop.Enabled := true;    //????
  //btnStart.Enabled := true;

end;

procedure TfrmMain.PLC_IN23;
var
  i, c, RxCnt: integer;
  PLCTemp, PInput: UInt64;
  RTemp: real;
  RxBytesOk: Boolean;
  Mask: UInt64;
  PLC_TempOutput: PLC_puffer;
begin
  RxBytesOk := false;
  PLCRx.A5 := 0;

  RxCnt := 0;
  PLCComm.CTS;       //port ellenőrzés
  PLC_RxOk := PLCComm.active and (GetLastError = 0);

  if not PLC_RxOk then
    PLCPanel.Color := piros
  else
    PLCPanel.Color := zold;

  if PLC_RxOk then   //HW ok
  try
    RxCnt := PLCComm.Readbuf(PLCRx, 100);
    PLCComm.PurgeRead;

    PLC_Output.CMD := 'w';
    PLC_Output.sum := '?';  //write outputs & send back inputs

    PLC_TempOutput := PLC_Output;
    if Form5.PLC_Direct_Out.Checked then
    begin
      PLC_TempOutput.OutBits := (PLC_TempOutput.OutBits or Form5.PLCOUT_SON) and Form5.PLCOUT_SOFF;
    end;
    PLCComm.WriteBuf(PLC_TempOutput.CMD, 4);

    if RxCnt = 0 then
      exit;

    if not (PLCRx.A5 = $A5) then
    begin
      PLC_RxOk := false;
      Label52.Caption := 'rx:' + inttostr(RxCnt) + '/ $A5 error';
    end;

    if PLC_RxOk then
      case RxCnt of
        25, 26, 27:
          begin
            Label52.Caption := 'rx:' + inttostr(RxCnt) + '/25;26;27';
            PLCPanel.Color := Zold;
            Form5.PLCOUT16(PLCRx.Output);
          end;

        34, 35:
          begin
            PLCRx.Output := PLCRx.OutputV2;
            Label52.Caption := 'rx:' + inttostr(RxCnt) + '/34;35';
            Form5.PLCOUT16(PLCRx.Output);
            PLCPanel.Color := Zold;
          end;

      else
        begin
          Label52.Caption := 'rx:' + inttostr(RxCnt) + '/length error';
          PLC_RxOk := false;
          PLCPanel.Color := Sarga;
        end;
      end; // case
  finally
  end;

  if not PLC_RxOk then
    PLCRx.Input := 0;

  if Form5.visible then
    form5.PLCIN32(PLCRx.Input);

    //nyomás modul
  PInput := 0;
  if NyomasPanel.Color = zold then
  begin
    i := $800000;
    for c := 1 to 8 do
    begin
      if (PAkt[c] >= PSmin[c]) and (PAkt[c] <= PSmax[c]) then
        PInput := PInput or (i shl c); // zöld
    end;
  end;



   //PNP/NPN invertálás
  if PLC_IN1_PNP.checked then
    PLCRx.Input := PLCRx.Input xor $00000FFF;
  if PLC_IN13_PNP.checked then
    PLCRx.Input := PLCRx.Input xor $00FFF000;

  PLCRx.Input := (PLCRx.Input and $ffffff) or PInput; //

  try
    if not PLC_RxOk then    //szimulálás hw nélkül
    begin
      if Form5.PLC_Direct_Input.Checked then
        PLCInput := Form5.PLCIN_SON;
    end
    else
    begin
      PLCPanel.Caption := 'PLC' + TikTak;

      PLCInput := PLCRx.Input;

      if Form5.PLC_Direct_Input.Checked then
      begin
        PLCInput := (PLCInput or Form5.PLCIN_SON) and Form5.PLCIN_SOFF;
      end;

      if Form5.Visible then
      begin
        Mask := PLCInput;

        for i := 1 to Form5.PLC_Input_box.Items.Count - 1 do
        begin
          Form5.PLC_Input_box.Checked[i] := (Mask and $1) > 0;
          Mask := (Mask shr 1);
        end;

        Mask := PLC_TempOutput.OutBits;

        for i := 1 to Form5.PLC_Out_Box.Items.Count - 1 do
        begin
          Form5.PLC_Out_Box.Checked[i] := (Mask and $1) > 0;
          Mask := (Mask shr 1);
        end;
      end;
    end;
  except
    ;
  end;

  if PLC_RxOk then
  begin
    if (PLCRx.ANA[1] < $FFF) then   //Motor startnál FFFFF miatt  23.07.18
    begin
                 // Current
      RTemp := PLCRx.ANA[1] * 6.8 / 1000;

      LP_Current := LP_Current + 0.1 * (RTemp - LP_Current);
      RTemp := LP_Current;

      if CRelClick then
      begin
        CRelClick := False;
        if CRelative.Checked then
          ZCurrent := RTemp
        else
          ZCurrent := 0;
      end;

      RTemp := RTemp - ZCurrent;

      if abs(RTemp - TC_Display) > 0.001 then
      begin
        TC_Display := RTemp;
        TCurrent.Caption := formatfloat('0.000', TC_Display) + ' A';
        if Form5.Visible then
          Form5.TCurrent.Caption := TCurrent.Caption;
      end;
    end;

      //Motor LH fordulat számláló
    if Form5.ClearMCnt then
      ClearMotorCnt(nil);

    if PLCInp(I_MotorPOZ) and not M_ImpLast then
    begin
      inc(MotorLHCnt);
      lblMotorCnt.Caption := IntToStr(MotorLHCnt);
      if Form5.Visible then
        Form5.lblMotorCnt.Caption := lblMotorCnt.Caption;
    end;

    M_ImpLast := PLCInp(I_MotorPOZ);

 ////////////

    //Pressure PLC PRessure
    RTemp := PLCRx.ANA[2] / 1000 - 1;

    if abs(RTemp - TP_Display) > 0.01 then
    begin
      TP_Display := RTemp;
      TPressure.Caption := formatfloat('0.00', TP_Display) + ' Bar';
      Form5.TPressure.Caption := TPressure.Caption;
    end;

    if Form5.Visible then
      for c := 0 to 5 do       //analog   5,6  7,8  9,10  11,12  13,14   15,16 byte
      begin
        PLCTemp := PLCRx.ANA[c + 1];
        Form5.AnalogIN.Cells[1, c] := rightstr('     ' + inttostr(PLCTemp and $0fff), 6);
      end;

    PLCTemp := PLCRx.M1Status;           //17
    if Form5.Visible then
      Form5.MotorSt.Cells[1, 0] := '  ' + inttoBin(PLCTemp, 8);     //

    PLCTemp := PLCRx.M1Pos;              //18,19
    if Form5.Visible then
      Form5.MotorSt.Cells[1, 1] := rightstr('     ' + inttostr(PLCTemp and $0fff), 6);

    PLCTemp := PLCRx.M2Status;           //20
    if Form5.Visible then
      Form5.MotorSt.Cells[1, 3] := '  ' + inttoBin(PLCTemp, 8);

    PLCTemp := PLCRx.M2Pos;              //21,22
    if Form5.Visible then
      Form5.MotorSt.Cells[1, 4] := rightstr('     ' + inttostr(PLCTemp and $0fff), 6);

    PLCTemp := PLCRx.Output;             //23,24
    lblFF.Visible := FFKikapcsolva;

     //PLC OUT visszaolvasott kijelzése
    if Form5.Visible then
      for i := 1 to Form5.PLCO.RowCount do         //PLC OUT1-16 kimenet kijelzés
      begin
        Form5.PLCO.Cells[1, i] := chr($30 + (PLCTemp and 1));
        PLCTemp := PLCTemp shr 1;
      end;

    if form5.PLC_Direct_Out.Checked then    //ha volt click annak elvégzése
    try
      c := Form5.GetOutClick;
      if (c > 0) then
        if Form5.PLC_Out_box.Checked[c] then
          PLC_Set(c)
        else
          PLC_ReSet(c);
    except
      ;
    end;

    // pc-ben előkészített PLC kimenet kijelzése
    if Form5.Visible and (PLCOutput <> PLC_OutPut.OutBits) then
    begin
      PLCOutput := PLC_OutPut.OutBits;
      PLCTemp := PLC_OutPut.OutBits;
      for i := 1 to Form5.PLC_Out_box.Items.Count do         //PLC OUT1-16 kimenet kijelzés
      begin
        Form5.PLC_Out_box.Checked[i] := odd(PLCTemp);
        PLCTemp := PLCTemp shr 1;
      end;
    end;
  end;
  lblFF.Visible := FFKikapcsolva;
end;

procedure TfrmMain.PLC_INPOL(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Mentes', 'PLCIN1PNP', PLC_IN1_PNP.checked);
  VTM_File.Writebool('Mentes', 'PLCIN13PNP', PLC_IN13_PNP.checked);

end;

procedure TfrmMain.SJ220_IN;
var
  tempSt, par: ansistring;
begin
  try
    SJ220Panel.Caption := 'SJ220' + TikTak;
  except
    ;
  end;

  case SJStatus of
    1:
      begin //várakozás mérésre st= 001-re
        setlength(tempSt, 2);
        SJ220.ReadBuf(tempSt[1], 2);     //ok

        if tempSt = 'OK' then
        begin
          tempSt := SJ220.ReadText;
          setlength(tempSt, length(tempSt) - 1);
          lblSJStatus.Caption := 'St:' + tempSt + TikTak;
        end;

        SJ220.PurgeRead; //  puffer ürítés
        SJ220.WriteText('RDSTU00'#$0D);
        if tempSt = '001' then
          SJStatus := 2;
      end;

    2:
      begin //várakozás mérésre  st= 000-ra
        setlength(tempSt, 2);
        SJ220.ReadBuf(tempSt[1], 2);

        if tempSt = 'OK' then
        begin
          tempSt := SJ220.ReadText;
          setlength(tempSt, length(tempSt) - 1);
          lblSJStatus.Caption := 'St:' + tempSt + TikTak;
          if tempSt = '000' then
          begin

            par := 'RDRES00';     //RDRES02 vagy 00
            SJ220.WriteText(par + ',01,00'#$0D);
            sleep(40);

            setlength(tempSt, 10);
            SJ220.ReadBuf(tempSt[1], 2);
            tempSt := SJ220.ReadText;
            trim(tempSt);
            if pos('.', tempSt) > 0 then
              tempSt[pos('.', tempSt)] := ',';
            setlength(tempSt, length(tempSt) - 1);
            try
              RaTemp := strToFloatP(tempSt);
            except
              ;
              RaTemp := -1;
            end;

            lblRa.Caption := 'Ra:' + formatFloat('0.000', RaTemp);  //Ra

            SJ220.WriteText(par + ',02,00'#$0D);
            sleep(40);

            setlength(tempSt, 10);
            SJ220.ReadBuf(tempSt[1], 2);
            tempSt := SJ220.ReadText;
            trim(tempSt);
            if pos('.', tempSt) > 0 then
              tempSt[pos('.', tempSt)] := ',';
            setlength(tempSt, length(tempSt) - 1);
            try
              RzTemp := strToFloatP(tempSt);
            except
              ;
              RzTemp := -1;
            end;

            lblRq.Caption := 'Rz:' + formatFloat('0.000', RzTemp);

            SJ220.WriteText(par + ',03,00'#$0D);
            sleep(40);

            setlength(tempSt, 10);
            SJ220.ReadBuf(tempSt[1], 2);
            tempSt := SJ220.ReadText;
            trim(tempSt);
            if pos('.', tempSt) > 0 then
              tempSt[pos('.', tempSt)] := ',';
            setlength(tempSt, length(tempSt) - 1);     //- <CR>
            try
              Rmaxtemp := strToFloatP(tempSt);
            except
              ;
              RmaxTemp := -1;
            end;
            lblRz.Caption := 'Rmax:' + formatFloat('0.000', RmaxTemp);
            SJStatus := 0;
            roughnessDone := true;
            case AktCNC of
              1: RzOk1 := true;
              2: RzOk2 := true;
              3: RzOk3 := true;
            end;
          end;      //000
        end;         //ok

        SJ220.PurgeRead; //  puffer ürítés
        SJ220.WriteText('RDSTU00'#$0D);

      end;      //2:

    3:
      begin //várakozás mérésre st= 000-re
        setlength(tempSt, 2);
        SJ220.ReadBuf(tempSt[1], 2);     //ok

        if tempSt = 'OK' then                //    nem kell!!!#
        begin
          tempSt := SJ220.ReadText;
          setlength(tempSt, length(tempSt) - 1);
          lblSJStatus.Caption := 'St:' + tempSt + TikTak;
        end;

        SJ220.PurgeRead; //  puffer ürítés
        SJ220.WriteText('RDSTU00'#$0D);
        if tempSt = '000' then
          SJStatus := 0;
      end;

  end;          //case

end;

function TfrmMain.WRSCell(r, fh: integer): boolean;
var
  s: ansistring;
  c: integer;
begin

  for c := 0 to LVDTTabla.ColCount do
  begin
    s := inttostr(c) + ',' + inttostr(r) + ',' + LVDTTabla.cells[c, r] + #$0d#$0a;
    filewrite(fh, s[1], length(s));
  end;
end;

procedure TfrmMain.xms(ms: dword);
begin
  ms := ms + gettickcount;
  while ms > gettickcount do
  begin
  end; //Application.ProcessMessages;   !!!!!! nem OK újra megkapja a vezérlést!!???
end;

procedure TfrmMain.ZMind(Sender: TObject);
var
  ARow: integer;
begin

  for ARow := 1 to LVDT_sen + FOG_Sens do
  begin
    try
      z_const[ARow] := strToFloatP(LVDTTabla.Cells[2, ARow]) + strToFloatP(LVDTTabla.Cells[5, ARow]);
    except
      ;
      z_const[ARow] := 0;
    end;
    LVDTTabla.Cells[5, ARow] := format('%8.2f', [z_const[ARow]]);
  end;
end;

procedure TfrmMain.ZoldGClick(Sender: TObject);
begin
  ZoldClick := true;
  ClickTimer := 3;
  if Sender = btnstart then SelCNC(1);
  startRequest := true;
end;

function TfrmMain.readIoLayout(): boolean;
var
  i : integer;
  iniPath : String;
  iniFile : TIniFile;

begin
  Result := false;
  try
    iniPath := ExtractFilePath(ParamStr(0)) + 'ioLayout.ini';
    iniFile := TIniFile.Create(iniPath);

    //----PLC_Outputs-------------------------------------------------------------------------------------

     O_FF:= StrToInt((iniFile.ReadString('PLC_Outputs-ertek', 'O_FF', '999')));
     O_LevegoBE:= StrToInt((iniFile.ReadString('PLC_Outputs-ertek', 'O_LevegoBE', '999')));
     O_CsucsZAR:= StrToInt((iniFile.ReadString('PLC_Outputs-ertek', 'O_CsucsZAR', '999')));
     O_CsucsNYIT:= StrToInt((iniFile.ReadString('PLC_Outputs-ertek', 'O_CsucsNYIT', '999')));
     O_MdarabBE:= StrToInt((iniFile.ReadString('PLC_Outputs-ertek', 'O_MdarabBE', '999')));
     O_MdarabKI:= StrToInt((iniFile.ReadString('PLC_Outputs-ertek', 'O_MdarabKI', '999')));
     O_Vilagitas:= StrToInt((iniFile.ReadString('PLC_Outputs-ertek', 'O_Vilagitas', '999')));
     O_HSzenzorEl:= StrToInt((iniFile.ReadString('PLC_Outputs-ertek', 'O_HSzenzorEl', '999')));
     O_MdarabLE:= StrToInt((iniFile.ReadString('PLC_Outputs-ertek', 'O_MdarabLE', '999')));
     O_LefujasBE:= StrToInt((iniFile.ReadString('PLC_Outputs-ertek', 'O_LefujasBE', '999')));
     O_LedG1:= StrToInt((iniFile.ReadString('PLC_Outputs-ertek', 'O_LedG1', '999')));
     O_LedG2:= StrToInt((iniFile.ReadString('PLC_Outputs-ertek', 'O_LedG2', '999')));
     O_LedSG:= StrToInt((iniFile.ReadString('PLC_Outputs-ertek', 'O_LedSG', '999')));
     O_MotorStart:= StrToInt((iniFile.ReadString('PLC_Outputs-ertek', 'O_MotorStart', '999')));

    //----PLC_Inputs-------------------------------------------------------------------------------------
    I_darabKINT := StrToInt((iniFile.ReadString('PLC_Inputs-ertek', 'I_darabKINT', '999')));
    I_darabBENT := StrToInt((iniFile.ReadString('PLC_Inputs-ertek', 'I_darabBENT', '999')));
    I_CsucsNYITVA := StrToInt((iniFile.ReadString('PLC_Inputs-ertek', 'I_CsucsNYITVA', '999')));
    I_CsucsZARVA  := StrToInt((iniFile.ReadString('PLC_Inputs-ertek', 'I_CsucsZARVA', '999')));
    I_MotorPOZ  := StrToInt((iniFile.ReadString('PLC_Inputs-ertek', 'I_MotorPOZ', '999')));
    I_darabUlek := StrToInt((iniFile.ReadString('PLC_Inputs-ertek', 'I_darabUlek', '999')));
    I_EmOK  := StrToInt((iniFile.ReadString('PLC_Inputs-ertek', 'I_EmOK', '999')));
    I_StartG1	 := StrToInt((iniFile.ReadString('PLC_Inputs-ertek', 'I_StartG1', '999')));
    I_StartCodeRead	 := StrToInt((iniFile.ReadString('PLC_Inputs-ertek', 'I_StartCodeRead', '999')));
    I_StopG	 := StrToInt((iniFile.ReadString('PLC_Inputs-ertek', 'I_StopG', '999')));

    //----ROBOT_Outputs-------------------------------------------------------------------------------------
    RO_DoorClosed := StrToInt((iniFile.ReadString('ROBOT_Outputs-ertek', 'RO_DoorClosed', '999')));
    RO_StartMeas_1 := StrToInt((iniFile.ReadString('ROBOT_Outputs-ertek', 'RO_StartMeas_1', '999')));
    RO_StartCalib := StrToInt((iniFile.ReadString('ROBOT_Outputs-ertek', 'RO_StartCalib', '999')));
    RO_StartDmcRead := StrToInt((iniFile.ReadString('ROBOT_Outputs-ertek', 'RO_StartDmcRead', '999')));
//    RO_5 := StrToInt((iniFile.ReadString('ROBOT_Inputs-ertek', 'RO_5', '999')));

    //----ROBOT_Inputs-------------------------------------------------------------------------------------
    RI_READY := StrToInt((iniFile.ReadString('ROBOT_Inputs-ertek', 'RI_READY', '999')));
    RI_BUSY := StrToInt((iniFile.ReadString('ROBOT_Inputs-ertek', 'RI_BUSY', '999')));
    RI_WpNotPresent := StrToInt((iniFile.ReadString('ROBOT_Inputs-ertek', 'RI_WpNotPresent', '999')));
    RI_CalNEEDED := StrToInt((iniFile.ReadString('ROBOT_Inputs-ertek', 'RI_CalNEEDED', '999')));
    RI_DmcNOK := StrToInt((iniFile.ReadString('ROBOT_Inputs-ertek', 'RI_DmcNOK', '999')));
    RI_DmcOK := StrToInt((iniFile.ReadString('ROBOT_Inputs-ertek', 'RI_DmcOK', '999')));
    RI_WpOK := StrToInt((iniFile.ReadString('ROBOT_Inputs-ertek', 'RI_WpOK', '999')));
    RI_WpNOK := StrToInt((iniFile.ReadString('ROBOT_Inputs-ertek', 'RI_WpNOK', '999')));
    RI_CalOK := StrToInt((iniFile.ReadString('ROBOT_Inputs-ertek', 'RI_CalOK', '999')));
    RI_CalNOK := StrToInt((iniFile.ReadString('ROBOT_Inputs-ertek', 'RI_CalNOK', '999')));

    Result := true;
  finally
    if not result then ShowMessage('I/O kiosztás olvasása fájlbol sikertelen!');

  end;

end;

procedure TfrmMain.FormCreate(Sender: TObject);
var
  i: Integer;
  d: Dword;
//  debug:boolean;
  dp: integer;
  ds: char;
  AChar: AnsiChar;
begin
  setMseq(3000);
  setAutoLogoutParameters();  //PM-25-0021
  setPlcVariables();
  readIoLayout();
  MSG_Panel.Top:=  (ClientHeight div 2 )- (MSG_Panel.Height div 2);     //PM-25-0004
  MSG_Panel.Left:=  (ClientWidth div 2 )- (MSG_Panel.Width div 2);      //PM-25-0004
  //Form5.btnIoSettings.OnClick(nil);


  DevelopBox.Top := 20;      //PM-25-0004
  init := true;


  NDebug := true;
  assOrig := AssertErrorProc;

  try
    //Jav 23.04.03. ???
    DecimalSeparator := ','; //ShowMessage(FloatToStr(1.23));
    ListSeparator := ';';   // ShowMessage(ListSeparator);
  except
    ;
  end;

  form5Active := false;

  eleresi_ut := ExtractFilePath(ParamStr(0));

  d := HIGH_PRIORITY_CLASS; //REALTIME_PRIORITY_CLASS;           //

  try
    ComPorts := TStringList.Create;
    ComPorts.Sorted := true;
  except
    ;
  end;

  HS := 1;

  try
    LoadFonts;
  except
  end;

  lblKalib.color := Piros;

  StatusPanel.Top := 26;  /// tervezésnél útben van

//form setup
  lblTitle.Transparent := true;
  frmMain.FormStyle := fsNormal;
  DevModeClick(Sender); //

  Etabla.ControlLook.FixedGradientFrom := $00D0B59B;
  Etabla.ControlLook.FixedGradientTo := $00D0B59B;
  STabla.ControlLook.FixedGradientFrom := $00D0B59B;
  STabla.ControlLook.FixedGradientTo := $00D0B59B;
  D_Tabla.ControlLook.FixedGradientFrom := $00D0B59B;
  D_Tabla.ControlLook.FixedGradientTo := $00D0B59B;

  TouchKey.Width := 415;
  TouchKey.Height := 514;

////////////////////


  PLC_OutPut.OutBits := 0;  //PLC ouput
  RIn.RIO := 0;             //robot output

  checkBox2.Checked := false; //szűrés KI

  PrgVerzio.Caption := misc('M0043', M0043) + Pver;    //# 'Verzió: CreateDt.inc-ből'

  clrd(Sender);  //09.03.25.

  try
    if FileExists('DDDD.dat') then
      d_tabla.loadFromBinFile('DDDD.dat');
    D_tabla.ColCount := 5;
    D_tabla.RowCount := 100;
    D_tabla.DefaultRowHeight := 20;
    D_tabla.ColumnHeaders.Clear;
    D_tabla.ColumnHeaders.Add(misc('M0044', M0044));  //'Dolgozó név');          //#
    D_tabla.ColumnHeaders.Add(misc('M0045', M0045));  //'d. kód');               //#
    D_tabla.ColumnHeaders.Add(misc('M0046', M0046));  //'Jog');                  //#
    D_tabla.ColumnHeaders.Add(misc('M0047', M0047));  //'jelszó');               //#
    D_tabla.ColumnHeaders.Add(misc('M0048', M0049));  //'nyelv');               //#
    d_kodol;

    FindLNG(Sender);  //elérhető nyelvek listája Dolgozó táblába

  finally
  end;

  DiagramSPV(Sender);

  try

    VTM_File := TIniFile.Create(extractfilepath(application.ExeName) + 'VTM.ini');
    VTM_File.UpdateFile;

    if (VTM_File.Readstring('Valtozok', 'SNr', '?') = '?') then
      VTM_File.Writestring('Valtozok', 'SNr', '');  //empty SNr

    if (VTM_File.Readstring('Valtozok', 'ProgramHDR', '?') = '?') then
      VTM_File.Writestring('Valtozok', 'ProgramHDR', '');  //empty SNr

    fejlec;

    try
      btnLoadLanguage(nil);
    except
    end;                  //selectr lang

    MatrixTimer.checked := VTM_File.Readbool('Valtozok', 'Matrix10sec', true);
    KulsoMeretTimer.checked:= VTM_File.Readbool('Valtozok', 'KulsoMeretMax',true );
    KMeretMax:=VTM_File.ReadInteger('Valtozok', 'KulsoMeretsec', 20);
    edtKMeretErvenyes.Text:=IntToStr(KMeretMax);

    edtExtMeasSenNr.Text := VTM_File.ReadString('Valtozok','KulsoEgssegTapintoja','0');

    cbExtMeasUsed.Checked := VTM_File.ReadBool('Valtozok','kulsoMeroEgysegVan',false);

    Kalibgyak.Text := VTM_File.ReadString('Valtozok', 'Kalib_ervenyes', '100');
    OperatorKalibNull.checked := VTM_File.Readbool('Valtozok', 'OperatorKalibNull', true);

    AutoRestart.checked := VTM_File.readbool('Valtozok', 'AutRestart', false);
    TouchEn.Checked := VTM_File.Readbool('Valtozok', 'TouchEn', true);
    WatchDog.checked := VTM_File.Readbool('Valtozok', 'MIdoFelugyelet', true);
    rgMeasUntil.ItemIndex := VTM_File.ReadInteger('Valtozok', 'MeresKeszHa',0);
    MintakerekPozicio.checked := VTM_File.Readbool('Valtozok', 'MintakerekFelugyelet', false);
    NincsFogutes.checked := VTM_File.Readbool('Valtozok', 'NincsFogutes', false);
    NincsZegerFigyeles.checked := VTM_File.Readbool('Valtozok', 'NincsZegerFigyeles', false);

    cbElhuzas.checked := VTM_File.Readbool('Valtozok', 'SzenzorElhuzasFelugyelet', true);
    cbKitolas.checked := VTM_File.Readbool('Valtozok', 'SzenzorKitolasFelugyelet', true);

    edtSensorPullLimit.Text := VTM_File.ReadString('Valtozok', 'SensorPullLimit', '200');
    edtSensorPullLimitExit(nil);

    cbTempDelay.checked := VTM_File.Readbool('Valtozok', 'TempDelayON', false);
    TempDelay.Text := VTM_File.ReadString('Valtozok', 'TempDelaySec', '10');

    cbTempDelay.Visible := true;
    TempDelay.Visible := true;
    Label91.Visible := true;

    cbFelfekves.checked := VTM_File.Readbool('Valtozok', 'DarabFelfekvesEllenorzes', true);

    cbCheckTempSenPos.checked := VTM_File.Readbool('Valtozok', 'TempSensorPozicioEll', true);

    cbEtalonDiagram.Checked := VTM_File.Readbool('Valtozok', 'EtalonDiagram', false);
    btnEtalonDig.Visible := cbEtalonDiagram.Checked;
    cbTKomp.Checked := VTM_File.Readbool('Valtozok', 'Hokomp', false);
    TMPEnabled.Checked := VTM_File.Readbool('Valtozok', 'TMPEnabled', false);
    TMPLogOnly.Checked := VTM_File.Readbool('Valtozok', 'TempLogOnly', false);


//    cbTKompClick(nil);

    KeziS := VTM_File.ReadInteger('Valtozok', 'KeziMeres', 0);

    cbForbidStartWithoutWp.checked := VTM_File.Readbool('Valtozok', 'InditasCsak_dbvel', true);
    CsakAjtoZarva.checked := VTM_File.Readbool('Valtozok', 'Ajtozarva', true);

    KodkezelesVan.checked := VTM_File.readbool('Valtozok', 'KodkezelesVan', false);
    DMCKell.checked := VTM_File.Readbool('Valtozok', 'DMCKell', true);
    cbKodtrimClick(nil);

    Negytizedes.checked := VTM_File.ReadBool('Valtozok', 'Negytizedes', false);

    SzFelugyelet.checked := VTM_File.ReadBool('Valtozok', 'SzenzorFelugyelet', false);
    CommNaplo.checked := VTM_File.Readbool('Valtozok', 'CommNaplo', false);

    SVillog.checked := VTM_File.Readbool('Valtozok', 'SzenzorVillog', true);

    HNSSor.text := VTM_File.ReadString('Valtozok', 'Gyartosor', 'MBQ');
    HNSGep1.text := VTM_File.ReadString('Valtozok', 'Gep1', '111-111');
    HNSGep2.text := VTM_File.ReadString('Valtozok', 'Gep2', '111-112');
    HNSGep3.text := VTM_File.ReadString('Valtozok', 'Gep3', '111-113');
    HNSGep4.text := VTM_File.ReadString('Valtozok', 'Gep4', '111-114');
    lblCNC.Caption := HNSGep1.text;

    HNSOperacio.text := VTM_File.readString('Valtozok', 'Operacio', 'OP1000');

    ment2.text := VTM_File.ReadString('Valtozok', 'MNaplo2', 'c:\');
    if (length(ment2.text) > 1) and not (RightStr(Ment2.Text, 1) = '\') then
      Ment2.Text := Ment2.Text + '\';

    Ment3.text := VTM_File.ReadString('Valtozok', 'MNaplo3', 'c:\');
    if (length(Ment3.text) > 1) and not (RightStr(Ment3.Text, 1) = '\') then
      Ment3.Text := Ment3.Text + '\';

    Ment4.text := VTM_File.ReadString('Valtozok', 'MNaplo4', 'c:\');
    if (length(Ment4.text) > 1) and not (RightStr(Ment4.Text, 1) = '\') then
      Ment4.Text := Ment4.Text + '\';

    MNaplo2.checked := VTM_File.readbool('Valtozok', 'MeresNaplo2', false);
    MNaplo3.checked := VTM_File.readbool('Valtozok', 'MeresNaplo3', false);
    MNaplo4.checked := VTM_File.readbool('Valtozok', 'MeresNaplo4', false);
    cbDateFormat.ItemIndex := VTM_File.ReadInteger('Valtozok', 'DatumFormatum',0);
    cbTimeFormat.ItemIndex := VTM_File.ReadInteger('Valtozok', 'IdoFormatum',0);
    cbDecimalMark.ItemIndex := VTM_File.ReadInteger('Valtozok', 'Tizedesjel',0);
    cbFileNameWithDate.Checked := VTM_File.readbool('Valtozok', 'DatumFajlNevbe', false);
    cbSeparateManAndAuto.Checked :=VTM_File.readbool('Valtozok', 'AutomatManualKulon', false);
    cbFileNameWithOperation.Checked :=VTM_File.readbool('Valtozok', 'OperacioFajlNevbe', false);
    rgPlacePnIn.ItemIndex := VTM_File.ReadInteger('Valtozok', 'rajzszamHelye',0);

    EditSQLTime.text := VTM_File.ReadString('Valtozok', 'SQLConnect', 'Password=zspswd;User ID=zsuser;Data Source=spc');  // nem kell #    //13.11.15.
    SQLEng.Checked := VTM_File.ReadBool('Valtozok', 'SQLEngedelyezve', false);
   // SJ220VanBox.Checked := VTM_File.ReadBool(RszKey, 'SJ220Van', false);

  except
    ;
  end;

  try
    dialog_br := VTM_File.ReadString('Valtozok', 'Br_szam_' + HNSOperacio.Text, '0');
    dialog_db := VTM_File.Readstring('Valtozok', 'dialog_db' + HNSOperacio.Text, '0');
  except
    ;
  end;

  imgUS.Left := FlagLeft;
  FlagLeft := Flagleft + 34;

  imgHU.Left := FlagLeft;
  FlagLeft := Flagleft + 34;

  try

    user(0);
    feltoltve := false;

    if not DirectoryExists('DATA') then
      CreateDir('DATA');

////////////////////////////////////////
    rajzszam.Items.Clear;
    rajzszam.Items.CommaText := RszBox;

    if fileexists('Draws.txt') then
      Rajzszam.Items.LoadFromFile('Draws.txt')
    else
      rajzszam.Items.CommaText := RszBox;
    try
      rajzszam.ItemIndex := VTM_File.Readinteger('Valtozok', 'rajzszam', 0);
      lblPN.Caption := rajzszam.Text;
      lblPN.AutoSize := true;
      lblPN.AutoSize := False;
      lblPN.Width := lblPN.Width + 20; //méret beállítás
    except
      ;
    end;

 //validálás és éredesség gykoriságok
    _LoadRPar(nil);

    ErdessegdbCnt1 := -1;
    ErdessegdbCnt2 := -1;
    ErdessegdbCnt3 := -1;

    isRMeasNeeded; // set erd kell

    RzOk1 := false; //mérni kell
    RzOk2 := false; //mérni kell
    RzOk3 := false; //mérni kell
//**********************


    btnKeyClick(nil);

    for i := 1 to s_beall.RowCount do
      s_beall.Cells[2, i] := '0';

    button50Click(Sender);

    szFelugyeletclick(Sender);

  except
    ;
  end;

  try

    EditDevName.Text := VTM_File.ReadString('Mentes', 'Port', 'COM1');
    LVDTDevName.Text := VTM_File.ReadString('Mentes', 'LVDTPort', 'COM5');
    RobotDevName.Text := VTM_File.ReadString('Mentes', 'RobotPort', 'COM2');
    AirgageDevName.Text := VTM_File.ReadString('Mentes', 'AirgageModulPort', 'COM7');
    DCMDevName.Text := VTM_File.ReadString('Mentes', 'MatrixPort', 'COM4');
    SJ220DevName.Text := VTM_File.ReadString('Mentes', 'SJ220Port', 'COM5');
    PModulDevName.Text := VTM_File.ReadString('Mentes', 'NyomasModulPort', 'COM6');
    FOG1DevName.text := VTM_File.ReadString('Mentes', 'FOG1Port', 'COM8');
    FOG2DevName.text := VTM_File.ReadString('Mentes', 'FOG2Port', 'COM9');
    JRKDevName.text := VTM_File.ReadString('Mentes', 'JRKMotorPort', 'COM9');
    TMPDevName.text := VTM_File.ReadString('Mentes', 'TMPPort', 'COM10');


    //PLC NPN/PNP                                                                                    lbl
    PLC_IN1_PNP.checked := VTM_File.Readbool('Mentes', 'PLCIN1PNP', False);
    PLC_IN13_PNP.checked := VTM_File.ReadBool('Mentes', 'PLCIN13PNP', False);

   //


    try
      MatrixVanBox.checked := VTM_File.Readbool('Valtozok', 'MatrixVan', false);
      //SJ220VanBox.checked := VTM_File.Readbool('Valtozok', 'SJ220Van', false);
    except
      ;
    end;
    try
      RobotEngedelyezve.checked := VTM_File.ReadBool('Valtozok', 'RobotEngedelyezve', False);
      RobotengedelyezveSetup(nil);
    except
      ;
    end;

    cbRobotStopLathato.checked := VTM_File.Readbool('Valtozok', 'RobotEngedelyezve', false);
    cbTempSensorAvailable.checked := VTM_File.ReadBool('Valtozok', 'BeepitettHomeroVan', False);
    cbAutostart.checked := VTM_File.Readbool('Valtozok', 'cbAutostartLathato', false);

    UzemPanel.Visible := RobotEngedelyezve.checked;

    PModulVan.checked := VTM_File.Readbool('Valtozok', 'NyomasModulVan', False);
    cbPtoum_Sqrtfv.checked := VTM_File.Readbool('Valtozok', 'AirgageSqrtFv', false);

    AirGModulVan.checked := VTM_File.Readbool('Valtozok', 'AirgageModulVan', false);

    VilagitasVan.checked := VTM_File.Readbool('Valtozok', 'VilagitasVan', true);

    cbSetMultilang.Checked := VTM_File.Readbool('Valtozok', 'MultiLNGEn', false);
    pnLNG.Visible := cbSetMultilang.Checked;
    cbAutLNG.Checked := VTM_File.Readbool('Valtozok', 'AutLNGEn', false);

    edtMCnt.Text := VTM_File.ReadString('Valtozok', 'MotorMCnt', '12');
    MotorCntExit(nil);

    OpenPLCClick(Sender); //PLC
    OpenLVDT(Sender); //LVDT
    AirGModulSetup(Sender); //airgae modul nyitás
    cbTKompClick(nil);

   if cbTKomp.Checked and cbTKomp.Checked then
      begin
        cbTKompClick(nil);
        OpenTMP(Sender); //temo meter
      end;


    MatrixVanSetup(nil);
      SJ220VanSetup(nil);




   //////////////////////////////////////////////////////////////
    cbFOGSen1.checked := VTM_File.Readbool('Valtozok', 'FOGUtes', false);
    FOG1.lblKey.Caption := 'FSEN1';
    FOG2.lblKey.Caption := 'FSEN2';

    cbFOGSenClick(nil);

 //// 2022.01.31 ide jött
    try
      S_tolt14(Sender);
    except
      ;
      ShowMessage('Sensor table load error!');
    end;
    try
      e_betolt(Sender);
    except
      ;
    end;
 ////////////


    if grpJRKMotor.Visible then
      JRKOpenlick(nil);

    PModulVanSetup(nil);

    MeretSetup(nil);

    originalTitle := lblTitle.Caption;
    Levego_BE();
    progSetupDone := true;
  except
    ;
  end;

// adatbázis kapcsolat

  HostEdit.Text := VTM_File.readString('SQL', 'Host', 'lpmsys-oh.linamar.com');     //localhost
  UserEdit.Text := VTM_File.readString('SQL', 'User', 'micropa');  //Palyik János
  PasswordEdit.Text := VTM_File.readString('SQL', 'PW', 'Palyik159');
  DatabaseEdit.Text := VTM_File.readString('SQL', 'Database', 'micropa');  //logisztika

  NaploTablaedit_OP1.Text := VTM_File.ReadString(RszKey, 'Table_OP1', 't0210200');  //'SQL' >> RszKey   2024.12.02
  NaploTablaedit_OP2.Text := VTM_File.ReadString(RszKey, 'Table_OP2', 't0210002');  //'SQL'
  NaploTablaedit_OP3.Text := VTM_File.ReadString(RszKey, 'Table_OP3', 't0210003');  //'SQL'
  NaploTablaedit_OP4.Text := VTM_File.ReadString(RszKey, 'Table_OP4', 't0210004');  //'SQL'

  NaploLIMIT.Text := VTM_File.ReadString('SQL', 'Table_LIMIT', 'LIMIT 1');        //17.04.16
  MQB2020.checked := VTM_File.Readbool('SQL', 'MQB2020', false);

  cbRefDimTable.checked := VTM_File.Readbool('SQL', 'RefDimensions', false);

  cbRszTabla.checked:=VTM_File.readbool('SQL', 'RszTabla',false);      //2024.11.29.

  SQLTabla:= NaploTablaedit_OP1.Text;
  if cbRszTabla.Checked then  SQLTabla:= lblPN.Caption+'_'+SQLTabla;

  grAktTabla.Caption := 'LPMSys tábla:' +SQLTabla;

  AudiLog1.SQL.Clear;
  AudiLog1.SQL.Append('SELECT * FROM ' + SQLTabla + ' order by id desc ' + NaploLIMIT.Text); //17.04.16.



  CTOut.Text := VTM_File.readString('SQL', 'Connect Time out', '2000');

  MySQL_Eng.checked := VTM_File.Readbool('SQL', 'MySQL_Eng', false);
  LPMPanel.Visible := MySQL_Eng.Checked;

  try
    if MySQL_Eng.Checked then
      ConnectSQL(Sender);
  except
    ;
  end;

  try
    Micropag.ActivePageIndex := 0;
  finally
  end;


  ShowMessage('Indításhoz nyomjon OK-t!'); //PM-25-0003: Ez ide kellet, különben a 4-ből 3 gép program induláskor vezérlést adott a: főszelepre, a szenzor elhuzásra és a csúcs nyitásra.


  SetupStatusPanel;
//  StatusPanel.visible := false;

  DevMode.Visible := DevMode.Checked;
  DevelopBox.Visible := DevMode.Checked;
  Szerviz2.tabvisible := DevMode.Checked;
  MLang_1.tabVisible := DevMode.Checked;
  pnl_Meas_TestPanel.Visible := DevMode.Checked;

  VrTimer1.Enabled := MySQL_Eng.Checked;

  init := false;
  Timer3.Interval := 2000;
  Timer3.Enabled := true;
  btnRCalibStart.Caption := 'Érdességmérő'#13#10'kalibrálása';
  disableStart();
  FormResize(nil);

end;

procedure TfrmMain.FormResize(Sender: TObject);
begin
  StatusPanel.Left := St2Panel.Left - (StatusPanel.Width + 5);
  MSG_Panel.Top:=  (ClientHeight div 2 )- (MSG_Panel.Height div 2); //PM-25-0004
  MSG_Panel.Left:=  (ClientWidth div 2 )- (MSG_Panel.Width div 2);  //PM-25-0004
  PanelP2.Left := Tabbelep.Width div 2 - PanelP2.Width div 2; //PM-25-0030
  ImageP1.Left :=  PanelP2.Width div 2 - ImageP1.Width div 2;   //PM-25-0030
  edtUser.Left :=  ImageP1.Left + 55;
  edtPW.Left :=  ImageP1.Left + 55;
  edtUser.Top := imageP1.Top +  78;
  edtPW.Top := imageP1.Top +  118;

  btnRCalibStart.Left := pnl_Meas_BottomPanel.Width - 165;

  pnl_Meas_MsgPanel.Left := etabla.Left;
  pnl_Meas_MsgPanel.Width := etabla.Width;
  pnl_Meas_MsgPanel.Top := etabla.Top + etabla.Height-2;

end;

procedure TfrmMain.S_tolt14(Sender: TObject);
var
  sor: integer;
  Draw:string;
begin
  Draw:=lblPN.Caption;  //2024.11.27.
  if not fileexists(eleresi_ut +Draw+ 'Sensor_cal_V20.dat') then  Draw:='';


  if not (Sender = nil) then
  try
    if fileexists(eleresi_ut +Draw+ 'Sensor_cal_V20.dat') then
    begin
      LVDTTabla.Clear;   //09.02.12.
      LVDTTabla.LoadFromFile(eleresi_ut +Draw+ 'Sensor_cal_V20.dat');
    end
    else
      MSG_DLG('M0050', M0050, mtError);     //#     'Hiba az kalibrációs adatok betöltésében!!!'

  except
    ;
  end;



 // LVDTTabla.Cells[0,0]:='-';
  LVDTTabla.Cells[1, 0] := '-';
  LVDTTabla.Cells[2, 0] := 'd[µm]';
  LVDTTabla.Cells[3, 0] := '-';
  LVDTTabla.Cells[4, 0] := 'm';
  LVDTTabla.Cells[5, 0] := 'z';
  LVDTTabla.ColCount := 6;

  LVDTTabla.RowCount := SensorTablaRowCnt; //LVDT_sen+1;

  for sor := 1 to LVDT_sen + FOG_Sens do
  begin
    f3sor := sor;
    set_F0mz(Sender);
  end;

  FOGSenTablaInit;

  cbEditSenName(Sender); // show hide sensors

end;

procedure TfrmMain.EtoltPrb(Sender: TObject);
begin
  ADTimer := 0;
  szamitas(2);
end;

procedure TfrmMain.EColHeader;
begin

  etabla.cells[1, 0] := misc('M0052', M0052); //'Névleges';              //#
  etabla.cells[2, 0] := misc('M0053', M0053); //'Tűrés max.';            //#
  etabla.cells[3, 0] := misc('M0054', M0054); //'Tűrés min.';            //#
  etabla.cells[4, 0] := misc('M0055', M0055); //'Beav. max.';            //#
  etabla.cells[5, 0] := misc('M0056', M0056); //'Beav. min.';            //#
  etabla.cells[6, 0] := misc('M0057', M0057); //'Etalon';                //#
  etabla.cells[7, 0] := 'Correlation';     //   Korreláció Shift  M0190 = Correlation

  etabla.cells[8, 0] := 'XSkála';
  etabla.cells[9, 0] := 'Xkorr. max';
  etabla.cells[10, 0] := 'Xkorr. min';
  Etabla.Cells[11, 0] := 'XKorr0';
  Etabla.Cells[12, 0] := 'XKorr1';
  etabla.cells[13, 0] := 'Cal,Val err';            //[20,x] kalibrálás vagy validálás hibás
  etabla.cells[14, 0] := 'Xmért rel';
  etabla.cells[15, 0] := misc('M0058', M0058);  //'mért';                 //#
  etabla.cells[16, 0] := misc('M0059', M0059);  //'eltérés graf. és szín';              //#
  etabla.cells[17, 0] := misc('M0060', M0060);  //'OK';                   //#
  etabla.cells[18, 0] := misc('M0061', M0061);  //'Tendencia';            //#
  etabla.cells[19, 0] := misc('M0062', M0062);  //'Kar./NOk';             //#
  etabla.cells[20, 0] := misc('M0020', M0020);  //'Etalon tolarencio kalibráláshoz';

  etabla.cells[21, 0] := misc('M0063', M0063);  //'Alsó minta';           //#
  etabla.cells[22, 0] := misc('M0064', M0064);  //'tűrés +/-';            //#
  etabla.cells[23, 0] := misc('M0065', M0065);  //'Felső minta';          //#
  etabla.cells[24, 0] := misc('M0066', M0066);  //'tűrés +/-';            //#
  etabla.cells[25, 0] := 'R.Control';

  etabla.cells[26, 0] := 'E.diagram';
  etabla.cells[27, 0] := 'S.méret';               //saját méret


end;

procedure TfrmMain.E_Betolt(Sender: TObject);
var
  i, k: integer;
  en: boolean;
begin

  try
    en := VrTimer1.Enabled;
    VrTimer1.Enabled := false;

    Kodveg.Text := VTM_File.ReadString('Valtozok', Rajzszam.text + '_KodVeg', '78');
    KodHossz.Text := VTM_File.ReadString('Valtozok', Rajzszam.text + '_KodHossz', '10');

    Kodmask.text := VTM_File.ReadString('Valtozok', rajzszam.text + '_KodMaszk', 'P-----/- --- ---- ----');

    LTH_regi_kod.text := VTM_File.ReadString('Valtozok', rajzszam.text + '_RegiKod', '02022-');
    LTH_uj_kod.text := VTM_File.ReadString('Valtozok', rajzszam.text + '_UjKod', '615122-');

    DCMin.KodMask := Kodmask.text;              // 2016.10.12  !!!!!

    FTUnit.ERowCount := TRow;
    FTUnit.Rajzszam := rajzszam.text;

    etabla.rowcount := TRow;    //3;
    etabla.colcount := 50;

    SetETablaCW(80);

    try
      if fileexists(eleresi_ut + rajzszam.text + '_e3.dat') then
      begin
        etabla.Clear;
        etabla.LoadFromFile(eleresi_ut + rajzszam.text + '_e3.dat');

        //23.02.16.
        LPMSys_MLoad(nil);
 end;
    except
      ;
      MSG_DLG('M0051', M0051, mtError);       //#  'Hiba a mérettábla betöltésében!!!'

    end;

    etabla.AddCheckBoxColumn(19, false, true);
    etabla.cells[0, 0] := 'V2.6';

  //fejlec;
    etabla.rowcount := TRow;
    etabla.colcount := 30; //25;

    EColHeader;

    etabla.cells[26, 0] := 'E.diadram';
    etabla.AddCheckBoxColumn(26, false, true);
    etabla.ColWidths[26] := 60;

    etabla.cells[27, 0] := 'S.méret';               //saját méret
    etabla.AddCheckBoxColumn(27, false, true);

    for i := 1 to et_sor do
      for k := 13 to 18 do
        Etabla.Cells[k, i] := '';

    for i := 6 to 14 do
      etabla.ColWidths[i] := 0;   //2020      22. Korreláció

    SetETablaCW(80);

    for i := 0 to etabla.ColCount - 1 do
    begin
      etw[i] := etabla.ColWidths[i];
      if (etw[i] > 0) and (etw[i] < 10) then
        etw[i] := 10;
      etabla.ColWidths[i] := etw[i];
    end;

    MindenMeretLatszik(Sender);           //sorok elrejtése

    szFelugyeletclick(nil);

    kalibralni := 0;
    KalibralniMost := now;
    LoadAktTend(Sender);

    LoadSTabla(nil);
    InitStabla(nil);  //selejttábla

    CopyNomEtalon(nil);


    //Load LPMSys table names





  finally
    VrTimer1.Enabled := en;
  end;

end;

procedure TfrmMain.E_Tablasortorles(Sender: TObject);
var
  e: integer;
begin
  e := strtoint(edit4.Text);
  if Sender = btnSorBeszuras then
    etabla.InsertRows(e, 1);
  if Sender = btnSorTorles then
    etabla.RemoveRows(e, 1);
end;

procedure TfrmMain.OpenPLCClick(Sender: TObject);
var
  x: boolean;
  SNr: ansistring;
  MSpeed: integer;
begin

  x := Tx_timer.Enabled;
  Tx_timer.Enabled := false;
  lblPLCSt.Caption := '-';
  lblPLCSt.Refresh;
  sleep(50);
  PLCComm.Close;
  PLCComm.DeviceName := EditDevName.Text;
  PLCComm.Open;

  if Sender = buttonOpenPLC then
  begin
    VTM_File.WriteString('Mentes', 'Port', PLCComm.DeviceName);
  end;

  PLCComm.WriteText('vvvv');
  sleep(50);
  lblPLCSt.Caption := PLCComm.ReadText;

  PLCComm.WriteText('sSN*');
  sleep(50);
  SNr := PLCComm.ReadText;
  lblPLCSt.Caption := lblPLCSt.Caption + ' SN:' + SNr;

  lblPLCSt.Color := Piros;
  if (pos('V2.', lblPLCSt.Caption) > 1) and (pos('PLC2416', lblPLCSt.Caption) > 1) then
    lblPLCSt.Color := Zold;


//  OldPLC:= pos('SN:',lblPLCSt.Caption)<1 ;   //22.09.19.  nincs SN régi plc
  Sleep(50);
  PLCComm.WriteText('aaaa');
  sleep(50);
  OldPLC := (PLCComm.ReadBufUsed = 26);

  try
    PLC_IN23;
    PLCComm.PurgeRead;
  except
    ;
  end;

  lblCOM1.Caption := 'opened';

  MotorSpeed.Text := VTM_File.ReadString('Valtozok', 'MotorSpeed', '80');

  MotorSpeedExit(nil);
  Sleep(20);
  PLCComm.WriteText('MDS*');  //DC Motor Stop
  sleep(20);
  PLCComm.WriteText('MDS*');  //DC Motor Stop
 //SetMotorSpeed(0);//

  MotorSpeed2.Text := VTM_File.ReadString('Valtozok', 'MotorSpeed2', '80');
  MotorSpeed2Exit(nil);
  sleep(20);

  Tx_timer.Enabled := x;
end;

procedure TfrmMain.OpenDCM(Sender: TObject);
begin
  label50.Caption := 'open ??';

  if Sender = Button7 then
    VTM_File.WriteString('Mentes', 'MatrixPort', DCMDevName.text);
  DCMDevName.text := VTM_File.readString('Mentes', 'MatrixPort', 'COM1');

  SR600.close;
  SR600.devicename := DCMDevName.text;
  SR600.open;

  DMCPanel.Visible := true;
end;

procedure TfrmMain.OpenAirgage(Sender: TObject);
var
  x: boolean;
  SNr: ansistring;
begin

  x := Tx_timer.Enabled;
  Tx_timer.Enabled := false;
  lblAirgageSt.Caption := '-';
  lblAirgageSt.Refresh;
  sleep(50);
  AirgageComm.Close;
  AirgageComm.DeviceName := AirgageDevName.Text;
  AirgageComm.Open;
  if AirgageComm.Active then
  begin
    btn_AirgageCMD(btn_ValveOFF);
    Sleep(50);
  end;

  if Sender = btnOpenAirgage then
    VTM_File.WriteString('Mentes', 'AirgageModulPort', AirgageComm.DeviceName);

  AirgageComm.WriteText('sSN*');
  sleep(50);
  AirgageComm.Readbuf(szemet[1], 999); //szemet

  AirgageComm.WriteText('vvvv');
  sleep(50);
  lblAirgageSt.Caption := AirgageComm.ReadText;

  AirgageComm.WriteText('sSN*');
  sleep(50);
  SNr := AirgageComm.ReadText;
  lblAirgageSt.Caption := lblAirgageSt.Caption + ' SN:' + SNr;

  if (pos('Airgage V2.', lblAirgageSt.Caption) > 1) then
    lblAirgageSt.Color := Zold;

  AirgageComm.Readbuf(szemet[1], 999); //szemet

  lblAirgageComm.Caption := 'open';
  Tx_timer.Enabled := x;
end;

procedure TfrmMain.OpenTMP(Sender: TObject);
begin
  label84.Caption := 'open';

  if Sender = btnOpenTMP then
    VTM_File.WriteString('Mentes', 'TMPPort', TMPDevName.text);
  TMPDevName.text := VTM_File.readString('Mentes', 'TMPPort', 'COM10');

  TMPCOMM.Close;
  TMPCOMM.DeviceName := TMPDevName.text;
  TMPCOMM.Open;

  TMPCOMM.SetRTS(False);  ///// Adafruit SAMD M0 miatt fontos!!!!
  TMPCOMM.setDTR(False);
  Sleep(30);
  TMPCOMM.setRTS(True);
  Sleep(30);
  TMPCOMM.setDTR(true);

//  TMPCOMM.WriteText('mode1');
//  Sleep(5);
//  TMPCOMM.WriteText('mode1');
//
//  TMPCOMM.WriteText('vvvv');
//  Sleep(200);
//  lblStTMP.Caption:=TMPCOMM.ReadText;
  TempPanel.Visible := true;

//  TMPCOMM.WriteText('mode0');
//  Sleep(5);
//  TMPCOMM.WriteText('mode0');


end;

procedure TfrmMain.TMPClose(Sender: TObject);
begin
  TMPComm.close;
  label84.Caption := 'closed';
end;

procedure TfrmMain.TMPCommRxChar(Sender: TObject; Count: Integer);
var
  IR: Int32;
  UR: UInt32;
begin
  sleep(3);
  if TMPComm.ReadBufUsed > 19 then
  begin
    TMPComm.ReadBuf(UR, 4);
    if (UR = $A5A5A5A5) then
    begin
      TMPComm.ReadBuf(IR, 4);
      TMPCelsius := IR / 1000;
      lblTMPTemp.Caption := FormatFloat('0.00', TMPCelsius) + 'C°';
      Form5.lblTMPTemp.Caption := lblTMPTemp.Caption;
      LVDTTabla.Cells[1, Temp_Sensor] := FormatFloat('0.00', TMPCelsius);
    end;
  end;
  TMPComm.PurgeRead;
end;

procedure TfrmMain.tmrRotationTimerTimer(Sender: TObject);
begin
  if isRotationInPosition then
    begin
      btnMotorKI.Click();
      tmrRotationTimer.Enabled := false;
    end;

end;

procedure TfrmMain.CloseAirgege(Sender: TObject);
begin
  AirgageComm.Close;
  lblAirgageComm.Caption := 'closed';
  lblAirgageSt.Caption := 'Type:?';
end;

/////////OPTO--------------------------

procedure TfrmMain.FOG1Openlick(Sender: TObject);
var
  x: boolean;
begin
  try
    x := Tx_timer.Enabled;
    Tx_timer.Enabled := false;
    FOG1.Comm1.DeviceName := FOG1DevName.text;

    FOG1.LoadHWPar(true);

    FOG1.ButtonOpenClick(nil);

    Label34.Caption := Trim(FOG1.SBar.Panels[0].Text) + '  ' + Trim(FOG1.SBar.Panels[1].Text);

    if Sender = btnOpenFOG1 then
      VTM_File.WriteString('Mentes', 'FOG1Port', FOG1DevName.text);

    OP1Start(Sender);
  finally
    Tx_timer.Enabled := x;
  end;
end;

procedure TfrmMain.OP1Start(Sender: TObject);
var
  CMD: AnsiString;
begin

  with FOG1 do
  begin

    CMD := TCMD.Text;

    if Length(CMD) = 4 then
    begin
      SendCMD(CMD);
      if cbCMDLog.Checked then
        Memo1.Lines.Append('-CMD:' + CMD);
      exit;
    end;

    if cbCMDLog.Checked then
      Memo1.Lines.Append('--OP1 Start-----');

    if cbCMDLog.Checked then
      Memo1.Lines.Append('--------------');
  end;
end;

procedure TfrmMain.FOG2Openlick(Sender: TObject);
var
  x: boolean;
begin
  try
    x := Tx_timer.Enabled;
    Tx_timer.Enabled := false;
    FOG2.Comm1.DeviceName := FOG2DevName.text;

    FOG2.LoadHWPar(true);
    FOG2.ButtonOpenClick(nil);

    Label33.Caption := Trim(FOG2.SBar.Panels[0].Text) + '  ' + Trim(FOG2.SBar.Panels[1].Text);

    if Sender = btnOpenFOG2 then
      VTM_File.WriteString('Mentes', 'FOG2Port', FOG2DevName.text);

    OP2Start(Sender);
  finally
    Tx_timer.Enabled := x;
  end;
end;

procedure TfrmMain.OP2Start(Sender: TObject);
var
  CMD: AnsiString;
  init: boolean;
begin

  with FOG2 do
  begin

    CMD := TCMD.Text;

    if Length(CMD) = 4 then
    begin
      SendCMD(CMD);
      if cbCMDLog.Checked then
        Memo1.Lines.Append('-CMD:' + CMD);
      exit;
    end;

    if cbCMDLog.Checked then
      Memo1.Lines.Append('--OP2 Start-----');

    ModeGroupe.ItemIndex := 3;

    DLoadSensor(nil);

    if cbCMDLog.Checked then
      Memo1.Lines.Append('---end--------');
  end;
end;

procedure TfrmMain.JRKOpenlick(Sender: TObject);
var
  x: boolean;
  v: integer;
  Mstart: AnsiString;
begin
  try
    x := Tx_timer.Enabled;
    Tx_timer.Enabled := false;
    JRKComm.DeviceName := JRKDevName.text;
    label57.Caption := 'open ??';

    JRKComm.close;
    JRKComm.devicename := JRKDevName.text;
    JRKComm.open;

    JRKComm.PurgeReadWrite;

    JRKComm.CTS;       //port ellenőrzés
    if JRKComm.active and (GetLastError = 0) then
    begin
      JRKComm.Writetext(AnsiChar($ff)); //stop motor
      Sleep(50);
      JRKComm.Writetext(AnsiChar($ff)); //stop motor
      Sleep(50);
      Mstart := #$e5 + #$17 + #$02;
      JRKComm.WriteBuf(Mstart[1], 3); //Get  VIN
      Sleep(50);
      if JRKComm.ReadBufUsed = 2 then
      begin
        v := 0;
        JRKComm.ReadBuf(v, 2);
        label57.Caption := ' JRK open OK.' + #$0d + #$0a + ' VIN =' + FormatFloat('0.000V', v / 1000);
      end
      else
        label57.Caption := ' JRK open OK. VIN??';
    end
    else
    begin
      label57.Caption := 'JRK open Error.';
              //JRKPanel.Color:=piros;
    end;
       //JRKPanel.Visible:=true;

    if not init then
      VTM_File.WriteString('Mentes', 'JRKMotorPort', JRKDevName.text);

  finally
    Tx_timer.Enabled := x;
  end;
end;

procedure TfrmMain.btnCloseFOG1Click(Sender: TObject);
begin
  FOG1.ButtonCloseClick(nil);
  Label34.Caption := FOG1.SBar.Panels[0].Text;
end;

procedure TfrmMain.btnCloseFOG1Clickxx(Sender: TObject);
begin
  FOG1.SensorMODE(Sender);
end;

procedure TfrmMain.btnCloseFOG2Click(Sender: TObject);
begin
  FOG2.ButtonCloseClick(nil);
  Label33.Caption := FOG2.SBar.Panels[0].Text;
end;

procedure TfrmMain.btnCodeReadClick(Sender: TObject);
begin
//  DMC := '';
//  DMC_OK := false;
//  lblDMC.Caption := 'no code';
//  SRCodeTimer := 0;
  clearDMC();
  setCodeReadReqest(true);
end;

procedure TfrmMain.setCodeReadReqest(b: boolean);    //PM-25-0030
begin
  codeReadRequest := b;
end;

procedure TfrmMain.btnCsucsNyitClick(Sender: TObject);
begin
  Csucs_Nyit();
end;

procedure TfrmMain.btnCsucsZarClick(Sender: TObject);
begin
  Csucs_Zar();
end;

procedure TfrmMain.btnDarabBEClick(Sender: TObject);
begin
  Darab_BE();
end;

procedure TfrmMain.btnDarabKIClick(Sender: TObject);
begin
  Darab_KI();
end;

procedure TfrmMain.JRKclose(Sender: TObject);
begin
  JRKComm.close;
  Label57.Caption := 'closed';
end;

procedure TfrmMain.ButtonCMDClick(Sender: TObject);
begin
  ShellExecute(Handle, 'open', 'cmd.exe', nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmMain.cbPTablaClick(Sender: TObject);
begin
  with NyomasTabla do
  begin
    if cbPTabla.Checked then
    begin
      FixedCols := 0;
      FixedRows := 0;
    end
    else
    begin
      FixedCols := 1;
      FixedRows := 1;
  //  PTablaMentes(nil);
      btnPTablaMentes.Visible := true;
      PTablaMinMax(nil);
    end;
  end;

end;

procedure TfrmMain.cbPtoum_SqrtfvClick(Sender: TObject);
begin
  if init then
    exit;

  VTM_File.Writebool('Valtozok', 'AirgageSqrtFv', cbPtoum_Sqrtfv.checked);

end;

procedure TfrmMain.cbRobotStopLathatoClick(Sender: TObject);
begin
  cbRobotSTOP.visible := cbRobotStopLathato.Checked;
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'cbRobotStopLathato', cbRobotStopLathato.checked);

end;

procedure TfrmMain.cbTKompClick(Sender: TObject);
begin
  HKbox.Visible := cbTKomp.Checked;
  //Label87.Visible := cbTKomp.Checked;  hőmérséklet label mindig látható legyen!
  //Panel12.Visible := cbTKomp.Checked;  hőmérséklet label mindig látható legyen!

  SetupStatusPanel;

  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'Hokomp', cbTKomp.Checked);
  VTM_File.Writebool('Valtozok', 'TMPEnabled', TMPEnabled.Checked);
  VTM_File.Writebool('Valtozok', 'TempLogOnly', TMPLogOnly.Checked);

end;

procedure TfrmMain.cbTWCamClick(Sender: TObject);
begin
  TWCamForm.Visible := cbTWCam.Checked;
end;

procedure TfrmMain.cbAutoStartClick(Sender: TObject);
begin
  cbContMes.Visible := cbAutostart.Checked;
  cbCont1Min.Visible := cbAutostart.Checked;

  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'cbAutostartLathato', cbAutostart.checked);

end;

procedure TfrmMain.cbCheckTempSenPosClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'TempSensorPozicioEll', cbCheckTempSenPos.checked);
end;

function TfrmMain.Median(sensor: integer; u: real): real;
var
  i, k, j: integer;
  max, mmax, temp: real;
  min, a: integer;
begin
  a := 10; //10;

  for i := a downto 1 do
    medi[sensor, i + 1] := medi[sensor, i];
  medi[sensor, 1] := u;

 //   Pick up window elements
  for i := 1 to a do
    wind[i] := medi[sensor, i];
  for j := 1 to a do   //10. legnagyobb
   //   Find position of minimum element
  begin
    min := j;
    for k := j + 1 to a do
      if (wind[k] < wind[min]) then
        min := k;
        //    begin

               //Put found minimum element in its place
    temp := wind[j];
    wind[j] := wind[min];
    wind[min] := temp;
          //  end;
  end;
   //   Get result - the middle element
  result := 0;
  for k := 3 to 7 do
    result := result + wind[k];
  result := result / 5;
end;

procedure TfrmMain.Inc_dbClick(Sender: TObject);
begin
  increment_db(true);
end;

function TfrmMain.IntToBin(value: LongInt; digits: integer): string;
var
  d: integer;
begin
  result := StringOfChar('0', digits);
  for d := 0 to digits - 1 do
  begin
    if Odd(value) then
      result[d] := '1';
    value := (value shr 1);
  end;
end;

//////////////////
procedure TfrmMain.ADOConnAfterConnect(Sender: TObject);
begin
  SQLSt.Caption := 'connected';
end;

procedure TfrmMain.ADOConnAfterDisconnect(Sender: TObject);
begin
  SQLSt.Caption := 'Not connected';
  LPMPanel.color := Piros;
end;

procedure TfrmMain.PLCOUTTabShow(Sender: TObject);
var
  i: integer;
begin

  if PLCOutEmpty = False then
    exit;
  POUTGrid.Repaint;

  PLCOutEmpty := false;

  if fileexists(eleresi_ut + 'PLCOUT.txt') then
  begin
    POUTGrid.Clear;
            //POUTGrid.LoadFromFile(eleresi_ut+'PLCTabla.dat');
    POUTGrid.LoadFromFile(eleresi_ut + 'PLCOUT.txt');
  end;
end;

//////////////////

procedure TfrmMain.LVDTTablaDblClickCell(Sender: TObject; ARow, ACol: Integer);
var
  m: Real;
begin
  if ARow < 1 then
    exit;
//  TX_Timer.Enabled:=false;

  if (ACol = 2) or (ACol = 5) then   // Znull
  begin
    try
      z_const[ARow] := strToFloatP(LVDTTabla.Cells[2, ARow]) + strToFloatP(LVDTTabla.Cells[5, ARow]);
    except
      ;
      z_const[ARow] := 0;
    end;
    LVDTTabla.Cells[5, ARow] := format('%8.2f', [z_const[ARow]]);
  end;

  set_F0mz(Sender);
//  TX_Timer.Enabled:=True;

end;

procedure TfrmMain.EgySor19();     //2019.10.19. az összes bit kiküldése (w parancs)
begin
   // if PLCComm.Active then
  try
    PLC_Output.CMD := 'w';
    PLC_Output.sum := '?';  //write outputs & send back inputs
    PLCComm.WriteBuf(PLC_Output.CMD, 4);
  finally
  end;
end;

procedure TfrmMain.EntertoTab(Sender: TObject; var Key: Char);
begin
  if not TouchEn.Checked then
    exit;

  if Key = #13 then
  begin
    SelectNext(Sender as TWinControl, True, True);
    Key := #0;
  end;
end;

function TfrmMain.SzenzorElhuzva: integer;
begin
  for result := 1 to LVDT_sen do
    if micron[result] > -100 then
      break;
  SHiba := result;
end;

function TfrmMain.SzenzorKitolva: integer;
begin
  for result := 1 to LVDT_sen do
    if micron[result] < 100 then
      break;
  SHiba := result;
end;

procedure TfrmMain.Kalibralva; //
var
  mentsd: boolean;
begin
  lblKalib.Color := Clcream;
  mentsd := false;

  try
    kalibralni := StrToInt(Kalibgyak.Text);   //db
  except
    ;
    kalibralni := 100;
    Kalibgyak.Text := '100';
    mentsd := true;
  end;

  try
    KalibralniMost := now + (strtoint(kalibgyakPerc.Text) / 1440);
  except
    KalibralniMost := now + (60 / 1440);  //60 perc
    KalibgyakPerc.Text := '60';
    mentsd := true;
  end;

  if mentsd then
    KalibGyakExit(nil);

  increment_db(False);

end; // óránként kalibrálni

procedure TfrmMain.increment_db(increment: boolean); // inc darab
var
  db: integer;
begin
  try
    if increment then
    begin

      dec(kalibralni);

      if AlsoMintaEllenorzes.Checked then
      begin
        inc(ValidMindbCnt);
        VTM_File.WriteInteger('Valtozok', 'ValidMindbCnt', ValidMindbCnt);  //mentés
      end;

      if FelsoMintaEllenorzes.Checked then
      begin
        inc(ValidMaxdbCnt);
        VTM_File.WriteInteger('Valtozok', 'ValidMaxdbCnt', ValidMaxdbCnt);  //
      end;

      if (SJ220VanBox.Checked) and (btnStart.Caption = 'START') then
        case AktCNC of
          1:
            if (ErdessegdbCnt1 >= 0) then
              inc(ErdessegdbCnt1);
          2:
            if (ErdessegdbCnt2 >= 0) then
              inc(ErdessegdbCnt2);
          3:
            if (ErdessegdbCnt3 >= 0) then
              inc(ErdessegdbCnt3);
        end;

    end; // else


    btnclValMin.Caption := inttostr(ValidMindbCnt);
    try
      db := strtoint(ValMinGyak.text);
    except
      ;
      ValMinGyak.Text := '50';
      db := 50;
    end;
    ValMin := (ValidMindbCnt + 1) >= db;

    btnclValMax.Caption := inttostr(ValidMaxdbCnt);
    try
      db := strtoint(ValMaxGyak.text);
    except
      ;
      ValMaxGyak.Text := '50';
      db := 50;
    end;
    ValMax := (ValidMaxdbCnt + 1) >= db;

    isRMeasNeeded;    //2020.02.19. erdesseg kell beállítás
  except
    ;
  end;
end;

function TfrmMain.kteszt_AF(KS: integer): boolean;
var
  xs: integer;
//Korr0,Korr1,
  DeltaKorr: real;
  ECnt, m, d: integer;
begin
  ECnt := 0;
  Result := true;

  case KS of
    1:      //21.01.22 Metrix Etalon ellenőrzés
      for xs := 1 to et_sor do
      try
        etabla.Cells[17, xs] := '';               //szín     =  mért - etalon  > etalon +/-

        if (etabla.RowHeights[xs] > 0) then
        begin                               //ellenőrzés ha minden adat kitöltve (mért -minta)> tűrés akkor hibás érték
          try
            DeltaKorr := strToFloatP(etabla.Cells[20, xs]);  // max aut korr
            if DeltaKorr = 0 then continue;

            if not FTForm.KaliTest(xs, DeltaKorr) then
            begin
              etabla.Cells[17, xs] := '*';      //sky blue hibás etelon méret
              inc(ECnt);
              Result := false;
            end;
          except

          end;

        end;

      except
      end;    //következő méret


    2, 3:
      try         //min, max validáslás
        m := 21;
        if KS = 3 then
          m := 23;
        d := m + 1;

        for xs := 1 to et_sor do
        try                          //ellenőrzés ha minden adat kitöltve (mért -minta)> tűrés akkor hibás érték
          if (etabla.RowHeights[xs] > 0) and (Length(etabla.Cells[m, xs]) > 1) then
          begin
            etabla.Cells[17, xs] := '';
            if abs(strToFloatP(etabla.Cells[15, xs]) - strToFloatP(etabla.Cells[m, xs])) > strToFloatP(etabla.Cells[d, xs]) then
            begin
              etabla.Cells[17, xs] := '*';
              Result := false;
            end;
          end;
        except
        end;

      except
        ;
      end;  //2,3:


  end;
end;

procedure TfrmMain.minosit;
var
  sor: integer;
  m, nom: real;
begin
  MPiros := 0;
  MSarga := 0;
  MZold := 0;
  MKar := 0;

  sorPt := 1; //innen indul
  SenErrCnt := 0;
  robotErrCnt := 0;
  KrantenErrCnt := 0;
  LPMSysErrCnt := 0;

  for sor := 1 to et_sor do
    Sorminosit(sor);  //Csak látható sorok

  AudiECode := LPMSysErrCnt + KrantenErrCnt;  //robot stop ghiba      robotErrCnt
end;

procedure TfrmMain.Sorminosit(sor: integer);
var
  m, nom, min, max: real;
  refCol, mi, ma: integer;
begin
  try
    etabla.Cells[17, sor] := '';
    if etabla.RowHeights[sor] < 1 then
      exit;

    m := strToFloatP(Etabla.Cells[15, sor]); //mért érték

    try
      max := strToFloatP(Etabla.Cells[2, sor]);
    except
      ;
      max := 0;
    end;
    try
      min := strToFloatP(Etabla.Cells[3, sor]);
    except
      ;
      min := 0;
    end;

    case K_seq of
      1:
        begin               //etalon
          exit;
//
//             try nom:=strToFloatP(Etabla.Cells[6,sor]);   except exit; end;//6. etalon
//             try max:= strToFloatP(Etabla.Cells[20,sor]); except;exit; end;
//             min:=-max;
//             if (m > (nom+max)) or (m < (nom+min)) then etabla.Cells[17,sor]:='2'   //piros
//                                                   else etabla.Cells[17,sor]:='0';  //zold
//             exit;
        end;
      2:
        begin               //valmin
          try
            nom := strToFloatP(Etabla.Cells[21, sor])
          except
            exit;
          end;
          ;//21. Val. min
          try
            max := strToFloatP(Etabla.Cells[22, sor]);
          except
            ;
            exit;
          end;
          min := -max;
          if (m > (nom + max)) or (m < (nom + min)) then
            etabla.Cells[17, sor] := '2'   //piros
          else
            etabla.Cells[17, sor] := '0';  //zold
          exit;
        end;
      3:
        begin                //valmax
          try
            nom := strToFloatP(Etabla.Cells[23, sor]);
          except
            exit;
          end; //23. Val. max
          try
            max := strToFloatP(Etabla.Cells[24, sor]);
          except
            ;
            exit;
          end;
          min := -max;
          if (m > (nom + max)) or (m < (nom + min)) then
            etabla.Cells[17, sor] := '2'   //piros
          else
            etabla.Cells[17, sor] := '0';  //zold
          exit;
        end;
    end;

    try
      nom := strToFloatP(Etabla.Cells[1, sor]);
    except
      exit;
    end; //1. névleges

    if (m > (nom + max)) or (m < (nom + min)) then
    begin
      etabla.Cells[17, sor] := '2';
      inc(MPiros);

      if (etabla.RowHeights[sor] > 0) then
      begin
        if (Etabla.Cells[19, sor] = etabla.CheckTrue) then
          inc(KrantenErrCnt)//Karantén  előző op hiba
        else
        begin
          inc(robotErrCnt); //robot NOk
          if (leftstr(etabla.cells[0, sor], 1) <> '/') then
            inc(LPMSysErrCnt);
        end;

      end;
    end     //piros gyártási tűrésen kívül
    else
    begin
      try
        max := strToFloatP(Etabla.Cells[4, sor]);
      except
        ;
        max := 0;
      end;
      try
        min := strToFloatP(Etabla.Cells[5, sor]);
      except
        ;
        min := 0;
      end;

      if (m >= (nom + max)) or (m < (nom + min)) // <=  abszolutérték miatt
        then
      begin
        etabla.Cells[17, sor] := '1';     //sárga beavatkozási határon kívül
        inc(MSarga);
      end
      else
      begin
        etabla.Cells[17, sor] := '0';     //zöld okés
        inc(MZold);
      end;
    end;

  except
    ;
    etabla.Cells[17, sor] := '';
  end;

end;

//    par um-ben!!!!!!
procedure TfrmMain.e_tolt2022(MSor: integer);
var
  M_Akt, M_Nom, Korr: real;
  fs: string;
  refCol: integer;
begin
  fs := '%1.3f';
  if Negytizedes.checked then
    fs := '%1.4f'; //21.03.12. ha nincs névleges akkor abszolútos

  try
    M_Akt := strToFloatP(etabla.Cells[15, MSor]);
  except
    M_Akt := 99901;
    etabla.Cells[16, MSor] := '';
    exit;
  end;

  refCol := 1;  //névleges


  case K_seq of
    1:
      refCol := 6;  //etalon
    2:
      refCol := 21;  //valmin
    3:
      refCol := 23;  //valmax
  end;

  try
    M_Nom := strToFloatP(Etabla.Cells[refCol, MSor]);       //1, névleges, etalon, valmin, valmax,
    M_Akt := M_Akt - M_Nom;                                 //eltérés
    etabla.Cells[16, MSor] := Format(fs, [M_Akt]);         //
  except
    etabla.Cells[16, MSor] := '';   //nincs nominal abszértékes
  end;
end;

procedure TfrmMain.RPuffTo_um;
var
  i, k, T1: integer;
  px: real;
  SInverz: boolean;
begin
  SInverz := false;

  FTForm.Panel3.visible := SInverz;

  if (LVDT_sen > 0) then  //LVDT ha van
    for i := 1 to LVDT_sen do
      for k := 1 to Mx do //meresszam
      try
        T1 := r_puff[i, k]; /// and $ffffffff;
        px := T1 / 100;   //konvertálás um-be
        px := px * m_const[i] - z_const[i];

        if SInverz then
          px := -px;

        SFTabla[i, k] := px / 1000;  //mm 2021.10.04 inverz !!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!
      except
        ;
        SFTabla[i, k] := 0;
      end;

  if (Temp_sensor > 0) then  //
    for k := 1 to Mx do //meresszam
    try
      T1 := r_puff[Temp_sensor, k]; /// and $ffffffff;
      px := T1 / 10000;
      SFTabla[Temp_sensor, k] := T1 / 10000;  //konvertálás C
    except
      ;
      SFTabla[Temp_sensor, k] := 0;
    end;

end;



procedure TfrmMain.s1Teszt0(Sender: TObject);
begin
  LPVal[1] := 0;
end;

procedure TfrmMain.AirPuffTo_um;
var
  i, Sen, P: integer;
  um: real;
//PRef:rel;
begin
//  try PRef:= 2000/AirgDISPL[15]; except;PRef:=1.0 end;
//  PRef:=(1-0.15)*PRef+ 0.15*PRef*PRef;

//  Ptoum;
  if not AirGModulVan.checked then
    exit;

  for i := 1 to Mx do //meresszam
  try

    PTank := Air_puff[15, i]; //pillanatnyi tank nyomás, minden szenzorra azonos
    for Sen := 1 to 12 do
    begin
      P := Sen + 50;
      try
        um := Ptoum(Sen, Air_puff[Sen, i]);       //pillanatnyi szenzornyomás
        SFTabla[P, i] := um / 1000;     //milliméter
      except
        ;
        SFTabla[P, i] := 0;
      end;
    end;
  except
    ;
  end;

end;

procedure TfrmMain.Szamitas(p: integer);
var
  i, k, kr, c, r, x_db, pt, T1: Integer;
  x, m1, m2, px, x1, x2, y1, y2, poz: real;   //,x0
  f: integer;
  b: boolean;
  asc: array[1..4] of Byte;
begin

  if p = 1 then        //ha nem betöltés volt
  begin
    RPuffTo_um;
    AirPuffTo_um;
  end;

  frmMain.sgTeszt.cells[1, i] := FTForm.Sheet.cells[8, i];
  frmMain.etabla.cells[15, i] := FTForm.Sheet.cells[8, i];

  SetTComp;
    //22.06.20 hőkompenzálás
//    if HKbox.Visible then
//     begin
//        FTForm.formulas[9,5]:='Alfa:';
//        FTForm.formulas[9,6]:='Temp:';
//
//        FTForm.formulas[10,5]:=edtHKAlfa.Text;   //külső adatok J5 oszlop: alfa
//        if (k_seq=1) then  FTForm.formulas[10,6]:=edEtalonC.Text   //külső adatok J6 oszlop: darab hofok
//                     else  FTForm.formulas[10,6]:=edDarabC.Text;
//     end else  FTForm.formulas[10,5]:='0';   //nincs hőkompenzálás
//    /////////////////////////////////////////////////////

  CopyRz(nil);
  CopyNomEtalon(nil); // etalon vagy etalon+korr


  FTForm.PreProc;
  FTForm.P_Eval(nil);
  formMain.copyVals(nil);

  try
    minosit;
  except
    ;
  end;

  try
    etabla.Refresh;
  except
    ;
  end;
end;

procedure TfrmMain.SzenAlapra(Sender: TObject);
var
  s: integer;
begin

  if not (MessageDlg(misc('M0130', M0130), mtWarning, [mbyes, mbno], 0) = mryes) then
    exit;  //#    'Biztosan alapra állítható a szenzorfelügyelet értékei?'

  for s := 2 to 24 do
  begin
    LVDTTabla.Cells[7, s] := '-';  //P2000
    LVDTTabla.Cells[8, s] := '-100';  //Etmin
    LVDTTabla.Cells[9, s] := '100';  //EtMax
    LVDTTabla.Cells[10, s] := '-500';  //Linmin
    LVDTTabla.Cells[11, s] := '500';  //LinMax
  end;
  MessageDlg(misc('M0131', M0131), mtinformation, [mbok], 0);    //#   'Átállítva, de nincs mentve. Ha menteni akarod, nyomj mentés gombot!'

end;

procedure TfrmMain.SzenTeszt(S1, S2, SE: integer);
begin
  if (S1 > 0) and not (LVDTTabla.Cells[6, S1] = '0') or (S2 > 0) and not (LVDTTabla.Cells[6, S2] = '0') then
  begin
    inc(SenErrCnt);
    etabla.Cells[20, SE] := '*'
  end
  else
    etabla.Cells[20, SE] := '';
end;

procedure TfrmMain.etablaCellValidateWide(Sender: TObject; ACol, ARow: Integer; var Value: WideString; var Valid: Boolean);
begin
  if (ACol <> 15) or (etabla.RowHeights[ARow] < 1) then
    exit;
  if (ARow < et_sor) or (ARow > et_sor + KeziS) then
    exit;
  minosit;

end;

procedure TfrmMain.etablaGetCellColor(Sender: TObject; ARow, ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
var
  error: integer;
begin

  if etabla.RowHeights[ARow] < 1 then
    exit;

  if (ARow < 1) or (ACol < 1) then
  begin
    ABrush.Color := $00D0B59B;
    exit;
  end;
    //selected row, col brush & font color
  if ABrush.Color = $70543c then
  begin
    ABrush.Color := $00D0B59B;
    AFont.Color := clWhite;
    exit;
  end;

  ABrush.Color := clwhite;

  case ACol of
    1:
      begin
        if TablaSzerk.Checked and (etabla.Cells[ACol, ARow] = '') then
          ABrush.Color := clYellow;
        exit;
      end;

    15:
      begin //mért oszlop
        try
          error := strtoint(etabla.Cells[17, ARow]);
          case error of
            0:
              ABrush.Color := Zold; //$32A51F;           //32A51F       Zold
            1:
              ABrush.Color := Sarga; //clYellow;
            2..5:
              ABrush.Color := Piros; //clRed;
          end;
        except
          ;
          if etabla.Cells[17, ARow] = '*' then
            ABrush.Color := $00F4D704  // skyBlue??
          else
            ABrush.Color := clwhite;
        end;
        exit;
      end;   //15:


    17:
      begin //grafikus kijelzés
        AFont.Color := clcream; //színkóg halványítása
        exit;
      end;

    18:
      begin //tendencia
        if odd(ARow) then
          ABrush.Color := $00EADCD0//színkóg halványítása
        else
          ABrush.Color := $00BBD8E3;
        exit;
      end;

  end;  //case


end;

procedure TfrmMain.etablaKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = 13) then
  begin
    Key := 0;
    keybd_event(40, 0, 0, 0);  //nyíl le
  end;
end;

procedure TfrmMain.etablaSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  AktRow := ARow;
  Label11.Caption := inttostr(AktRow);
end;

procedure TfrmMain.set_F0mz(Sender: TObject);
var
  sensor, i: integer;
  k: double;
begin
  sensor := f3sor;
  i := f3sor;
  if Sender = Button34 then
  begin
    sensor := 1;
    i := LVDTTabla.RowCount;
  end;
  for sensor := sensor to i do
  try
    try
      m_const[sensor] := strToFloatP(LVDTTabla.Cells[4, sensor]);
    except
      ;
      m_const[sensor] := 1.0;
      LVDTTabla.Cells[4, sensor] := '1,0';
    end;
    try
      z_const[sensor] := strToFloatP(LVDTTabla.Cells[5, sensor]);
    except
      ;
      z_const[sensor] := 0.0;
      LVDTTabla.Cells[5, sensor] := '0,0';
    end;
  finally
  end;
end;

procedure TfrmMain.nagyito1Click(Sender: TObject);
begin
  if nagyito1.State = cbChecked then
    nagyito_ablak.Show;
  if nagyito1.State = cbUnChecked then
    nagyito_ablak.Close;
end;

procedure TfrmMain.naploMind(Sender: TObject);
begin
  Audi2D := '1234567/0123';
  mert_mentesMind(Sender);     //mentes, ha nem kalibrálás

  Audi2D := '1234567-3210';
  mert_mentesMind(Sender);     //mentes, ha nem kalibrálás


end;

procedure TfrmMain.LVDTTablaGetCellColor(Sender: TObject; ARow, ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
var
  p: real;
  st, cl: integer;
begin

  if PageControl1.ActivePage <> Tabsensor then
    exit;

  if (ACol < 1) or (ARow < 1) then
    exit;

  p := strToFloatP(Nyomastabla.Cells[2, ARow]);

  if ARow <= LVDT_sen then
    case ACol of
      1:
        if abs(strToFloatP(LVDTTabla.Cells[1, ARow])) < 50 then
          ABrush.color := Zold;

      6, 8, 9, 10, 11:
        begin

          if length(LVDTTabla.Cells[6, ARow]) < 1 then
            exit;
          st := round(strToFloatP(LVDTTabla.Cells[6, ARow]));
          if st > 0     //st
            then
            cl := $00F7AFFE  //pink;
          else
            cl := Zold;
          case ACol of
            6:
              ABrush.color := cl;
                                    //7: if (st and 1)>0 then ABrush.color:=cl;
            8:
              if (st and 2) > 0 then
                ABrush.color := cl;
            9:
              if (st and 4) > 0 then
                ABrush.color := cl;
            10:
              if (st and 8) > 0 then
                ABrush.color := cl;
            11:
              if (st and 16) > 0 then
                ABrush.color := cl;
          end;

          exit;
        end;
    end;

  if ARow > LVDT_sen then     //Fogütés
    if (ACol = 1) and (abs(strToFloatP(LVDTTabla.Cells[1, ARow])) < 100) then
      ABrush.color := Zold
    else
      ABrush.color := clAqua;

  if Nagyito1.Checked and (AktTabla = 1) and (ACol = sc) and (ARow = sr) then
    Nagyito_ablak.Label1.Color := ABrush.color;

end;

procedure TfrmMain.LVDTTablaSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  sc := ACol;
  sr := ARow;
  AktTabla := 1;
  f3sor := ARow;

  lblMsetSen.Caption:='S'+IntToStr(ARow);
  btnSet_m.Caption:='Set m: '+ lblMsetSen.Caption;
  SmSensor:=ARow;
end;

procedure TfrmMain.btnIOPanelClick(Sender: TObject);
begin
 // if CL<>nil then


  fillProps([Form5], cl);    //CurrentLNG


  if Robotengedelyezve.Checked then
    Form5.Width := 976
  else
    Form5.Width := 655;

  PLCOutput := $ffffffffffffffff; //-1;
  PLCInputLast := $ffffffffffffffff; //frissítés hez kell

  form5Active := true;

  Form5.Visible := true;
end;



procedure TfrmMain.btnMaximClick(Sender: TObject);
begin
  btnMaxim.Visible := false;
  btnNormal.Visible := true;
  WindowState := wsMaximized;
end;

procedure TfrmMain.btnMinimizeClick(Sender: TObject);
begin
  application.Minimize;
end;

procedure TfrmMain.btnNextStepClick(Sender: TObject);
begin
  setjumpToNextStep(True);
end;

procedure TfrmMain.btnNormalClick(Sender: TObject);
begin
  btnMaxim.Visible := true;
  btnNormal.Visible := false;
  application.NormalizeTopMosts;
  WindowState := wsNormal;
end;

procedure TfrmMain.btnMotorBEClick(Sender: TObject);    //PM-25-0030
begin
  Motor_BE();
end;

procedure TfrmMain.btnMotorKIClick(Sender: TObject);
begin
  Motor_KI();
end;

procedure TfrmMain.btnMotorToNextPosClick(Sender: TObject);   //PM-25-0030
var
  rotationNeeded: boolean;
begin
  btnMotorBE.Click();
  tmrRotationTimer.Enabled := true;
end;

procedure TfrmMain.btnMouseEnter(Sender: TObject);
begin
  with Sender as TPanel do
    Color := clMouseEnter;
end;

procedure TfrmMain.btnMouseLeave(Sender: TObject);
begin
  with Sender as TPanel do
    Color := clMouseLeave;
end;

procedure TfrmMain.btnMxPauseClick(Sender: TObject);
begin
  btnMxPause.Caption := label3.Caption;
end;

procedure TfrmMain.OKClick(Sender: TObject);
var
  j, x: integer;
begin
  FFKikapcsolva := false;
  chkLicence;

  FTForm.Dec4.Checked := Negytizedes.checked;

  //  HideComps;

  DevModeClick(nil);

  if TempPW = '' then
    TempPW := edtPW.Text;

  Kbd_Panel.Visible := false;
  Kbd_Panel.Refresh;

  Akt_dolgkod := TempUser; //edtUser.Text;
  edtUser.text := misc('M0132', M0132);  //'Felhasználó';     //#
  edtUser.Font.Color := $0070543C;

  Akt_jelszo := TempPW; //edtPW.Text;
  edtPW.PasswordChar := #0;
  edtPW.text := misc('M0133', M0133);  //'Jelszó';            //#
  edtPW.Font.Color := $0070543C;

  imScope.visible := false;
  btnStart.Visible := false;

  lblDolgozo.Caption := '????';
  btnSelejtTorles.Enabled := false;

  ChmCalculator.Visible:=false;

  user(0);
  if Sender = btnKilep then
    exit;

  UserLNG := CurrentLNG;

  micropag.Visible := false;
  Szerviz2.tabvisible := false;
  UzemPanel.Visible := Robotengedelyezve.Checked; //21.02.276. true;
  OEMSetup.TabVisible := false;
  FOG1SetupTab.TabVisible := false;
  FOG2SetupTab.TabVisible := false;
  cbOffsetNull.Visible := False;
  cbService.Visible := false;
  cbService.Checked := false;
  cbTWCam.Visible := false;
  TWCamForm.Visible := false;

  PLCOUTTab.TabVisible := false;

  OEM := (rightstr(PRGVerzio.Caption, 4) = Akt_jelszo);

  ChmCalculator.Visible:=OEM;

  if OEM then
  begin

    OEMSetup.TabVisible := true;

    Szerviz2.tabvisible := true;
    PLCOUTTab.TabVisible := true;

    cbOffsetNull.Visible := true;

    FOG1SetupTab.TabVisible := cbFOGSen1.Checked;
    FOG2SetupTab.TabVisible := cbFOGSen1.Checked;

    cbTWCam.Visible := true;

   
    Akt_jelszo := '0630';
  end;

  //FFBe(); ////
  btnFFBE.Enabled := false;
  btnFFKI.Enabled := false;

  if Akt_jelszo = '0630' then        //23.03.27.
  begin
    btnFFBE.Enabled := true;
    btnFFKI.Enabled := true;
  end;

  SetOEM(OEM);    //23.04.03.


  if OEM or (Akt_jelszo = '0630') or Szerviz2.tabvisible then     // (leftstr(Akt_jelszo,4)='0630')
  begin
    s := VTM_File.readString('Valtozok', 'P2', '?');
    if s = '?' then
    begin
      VTM_File.writeString('Valtozok', 'P2', '');
      s := '';
    end;

    if (Akt_jelszo = '0630' + s) or Szerviz2.tabvisible then
    begin

      lblDolgozo.Caption := 'Admin';

      JogCombo.Items.Clear;
      JogCombo.Items.Append('1.operator'); //+misc('M0134',M0134));   //#  'operátor'
      JogCombo.Items.Append('2.technican'); //+misc('M0135',M0135));   //#  'gépbeállító'
      JogCombo.Items.Append('3.p.engineer'); //+misc('M0136',M0136));   //#  'p.mérnök'

      for j := 1 to D_tabla.RowCount - 1 do
        D_tabla.RowHeights[j] := 20;

      D_tabla.ColWidths[2] := 100;
      D_tabla.ColWidths[3] := 100;
      D_tabla.ColWidths[4] := 100;

      micropag.Visible := true;
      cbService.Visible:=true; //PPM

      user(3);
    end;
    exit;
  end;   //0630


  if Akt_dolgkod = '' then
  begin
    MSG_DLG('M0137', M0137, mtWarning);     //#    'Töltsd ki a dolgozó kódot!'
    exit;
  end;

  dolg := 1;
  while (not (d_tabla.Cells[1, dolg] = Akt_dolgkod) and (dolg < d_tabla.RowCount + 1)) do           //
    inc(dolg);

  if dolg > d_tabla.RowCount - 1 then
  begin
    MSG_DLG('M0138', M0138, mtError); //#   'Nincs ilyen dolgozó!'
    exit;
  end;

  if d_tabla.Cells[3, dolg] <> Akt_jelszo then
  begin
    MSG_DLG('M0139', M0139, mtError);        //#  'Hibás jelszó!'
    exit;
  end;

  s := d_tabla.Cells[2, dolg]; //jog;
  try
    x := StrToInt(s[1]);
  except
    ;
    x := 0;
  end;

  if x > 0 then
    user(x);

  if x = 2 then
    for j := 1 to D_tabla.RowCount - 1 do
      if LeftStr(D_tabla.Cells[2, j], 1) = '3' then
        D_tabla.RowHeights[j] := 0;   //#   'p.mérnök'

  edtUser.Text := d_tabla.Cells[0, dolg];
  lblDolgozo.Caption := edtUser.Text;
  setMseq(3000);
end;

function TfrmMain.VesszoToPont(s: AnsiString): AnsiString;
var
  i: Integer;
begin
  for i := 1 to Length(s) do
    if s[i] = ',' then
      s[i] := '.';
  VesszoToPont := s;
end;

procedure TfrmMain.e_mentes(Sender: TObject);
var
  dt, s, Draw: string;
  sa: ansistring;
  r, c, fh: integer;
  fi: file;
begin

  if Length(EditNewDraw.text) > 0 then
    Draw := EditNewDraw.text // new draw
  else
    Draw := lblPN.caption; //+dt;
  TablaSzerk.Checked := false;

  CopyNomEtalon(nil);

  // Biztonsági mentés, mivel a használt felülíródik
  btnTablaMent.Enabled := false;
  dateTimeToString(dt, '_yymmdd_hhmmss', now);

  if not (directoryexists(eleresi_ut + 'C_Archiv')) then
    if not (createdir(eleresi_ut + 'C_Archiv')) then
      MSG_DLG('M0144', M0144 + eleresi_ut + 'C_Arhiv', mtError);         //#     'Nem sikerült könytárat létrehozni!!  '


  dt := Draw + FileNow;
  etabla.SaveToFile(eleresi_ut + 'C_Archiv\' + dt + '_e3.dat');

  etabla.SaveToFile(eleresi_ut + Draw + '_e3.dat');
  SaveAktTend(Sender);

  SaveDim(Sender);

  xms(500);
  btnTablaMent.Enabled := true;

end;

procedure TfrmMain.s_mentes(Sender: TObject);
var
  dt, Draw: string;
begin
  if Length(EditNewDraw.text) > 0 then
    Draw := EditNewDraw.text // new draw
  else
    Draw := lblPN.caption; //+dt;

  dateTimeToString(dt, '_yymmdd_hhmmss', now);

  if not (directoryexists(eleresi_ut + 'C_Archiv')) then
    if not (createdir(eleresi_ut + 'C_Archiv')) then
      MSG_DLG('M0144', M0144 + eleresi_ut + 'C_Arhiv', mtError);         //#     'Nem sikerült könytárat létrehozni!!  '


  dt := Draw + FileNow;
  LVDTTabla.SaveToFile(eleresi_ut + 'C_Archiv\' + dt + '_Scal_V20.dat');
//  LVDTTabla.SaveToFile(eleresi_ut + 'Sensor_cal_V20.dat');
  LVDTTabla.SaveToFile(eleresi_ut +Draw +'Sensor_cal_V20.dat'); //2024.11.28. mentes rajzhoz



  xms(500);
end;

procedure TfrmMain.Etalon_adatokKeyPress(Sender: TObject; var Key: Char);
begin
  if Key = #8 then
    Exit;
  if Key = ',' then
    Exit;
  if (Key < '0') or (Key > '9') then
    Key := #0;
end;

procedure TfrmMain.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  TX_Timer.Enabled := false;

  Sleep(10);
  PLC_OutPut.OutBits := 0;
  EgySor19; // minden kikapcsoás
  Sleep(10);

  AudiConnection.Close;
  cl.free;

  ComPorts.Free;
  PLCComm.Close;
  LVDTComm.Close;

  if AirgageComm.Active then
    AirgageComm.Close;
  if FOG1.Comm1.Active then
    btnCloseFOG1Click(nil);
  if FOG2.Comm1.Active then
    btnCloseFOG2Click(nil);
  if RobotComm.Active then
    RobotComm.Close;
  if JRKComm.Active then
  begin
    Motor_KI();
    Sleep(50);
    Motor_KI();
    JRKComm.Close;
  end;

  if SR600.Active then
    SR600.Close;

end;

procedure TfrmMain.meres_stop(Sender: TObject);
var
  dt: dword;
begin
  dt := gettickcount;
  dt := dt + 100;      //VT   200
  while dt > gettickcount do
  begin
  end;

  pnl_Meas_MsgPanel.Color := $00493524;

  btnResetAll.click; //

  setMseq(1);

  TabMeres.OnEnter(Sender);
  crdef(crDefault);
end;

procedure TfrmMain.meres_stop2(Sender: TObject);
begin
  if not Tabmeres.TabVisible then   exit;
  btnStop.Color := clRed;
  ClickTimer := 3;
  startRequest := false;
  stopRequest := true;
  //LedRefresh();
end;

procedure TfrmMain.crdef(c: tcursor);
begin
  TabMeres.Cursor := c;
  PageControl1.Cursor := c;
  btnStart.cursor := c;
end;

procedure TfrmMain.PingLPMSys(Sender: TObject);
begin

  try

    if (getMseq() > 1) or not MySQL_Eng.Checked then
    begin
      VrTimer1.Enabled := false;
      exit;          //16.03.14.

    end;
    try
      if AudiConnection.Connected then
      begin
        AudiConnection.Ping;          //17.04.06.
        if (rightstr(LPMPanel.Caption, 1) = '/') then
          LPMPanel.Caption := 'LPMsys\'
        else
          LPMPanel.Caption := 'LPMsys/';
      end;
    except
      ;
    end;


//   SLED.Visible:=(SzFelugyelet.Checked and (SenErrCnt>0) and (odd(sqlcnt)or not Svillog.Checked));

 // SQL Time frissítés 10 percenként
    if SQLCnt > 1200 then
    begin
      if SQLEng.Checked then
        SQLGetDate(Sender);  //SQL idő lekérdezés frissítés óránként
      SQLCnt := 0;
    end;
    inc(SQLCnt);
  finally
  end;
end;

procedure TfrmMain.TabbelepShow(Sender: TObject);
begin
  TempUser := '';
  TempPW := '';

  edtUser.text := misc('M0132', M0132);  //# MSS 'Felhasználó'
  edtUser.Font.Color := $0070543C;

  edtPW.PasswordChar := #0;
  edtPW.text := misc('M0133', M0133);    //#  MSS 'Jelszó'
  edtPW.Font.Color := $0070543C;

  MSG_Panel.Top := 150;

  FocusControl(BtnKilep);

end;

procedure TfrmMain.TabEnter(Sender: TObject; var Key: Char);
begin
  if Key = #13 then
  begin
    SelectNext(Sender as TWinControl, True, True);
    Key := #13;
  end;
end;

procedure TfrmMain.TablaSzerkClick(Sender: TObject);
begin
  etabla.RepaintCol(1);
end;

procedure TfrmMain.TabmeresEnter(Sender: TObject);
begin
  Kbd_Panel.Visible := false;

  if getMseq() > 1 then
    exit; //mérés fut

  HS := 1;
  setMseq(1);
  xms(200);
end;

procedure TfrmMain.TabSheet2Show(Sender: TObject);
begin
  DBNavigator2.Enabled := micropag.Visible;
end;

procedure TfrmMain.S3150Mentes(Sender: TObject);
var
  dt, m2: string;
  fh, fh2, i, sen, k, z: integer;
  fi: file;
begin
  dt := 'S31S50.txt';
  try
    if fileexists(dt) then
      fh := fileopen(dt, fmopenWrite or fmShareDenyNone)
    else
    begin
      fh := filecreate(dt);
    end;

    fileseek(fh, 0, 2);  //append
    s := Audi2D + #9;

    for i := 31 to 50 do
      s := s + FTForm.Sheet.Cells[3, i] + #9;

    s := s + #13 + #10;
    filewrite(fh, s[1], length(s));
  except
  end;
  try
    fileclose(fh);
  except
  end;
end;



function TfrmMain.getFilePaths(): TStringArray;      //PM-25-0030
var
  i : integer;
  paths : TstringArray;
  pn: string;
begin

  //Mappa utak generálása
  SetLength(paths,4);
  if rgPlacePnIn.ItemIndex = 0 then pn := lblPN.Caption + '\' else pn := '';
  if MNaplo2.Checked then paths[0] :=  Ment2.text + pn else paths[0] := '';
  if MNaplo3.Checked then paths[1] :=  Ment3.text + pn else paths[1] := '';
  if MNaplo4.Checked then paths[2] :=  Ment4.text + pn else paths[2] := '';
  if (not MNaplo2.Checked) and (not MNaplo3.Checked) and (not MNaplo4.Checked) then paths[3] := eleresi_ut + 'DATA\' + pn
    else paths[3] := '';

  //Mappák létrehozása ha kell
  for i := 0 to Length(paths) - 1 do
    begin
       if Length(paths[i]) <= 2 then continue;
       if not DirectoryExists(paths[i]) then ForceDirectories(paths[i]);
    end;

  result := paths;

end;

function TfrmMain.getFileName(): string;            //PM-25-0030
var
  fileName, temp : string;
begin
        fileName := '';
        temp := '';
        if cbFileNameWithOperation.Checked then fileName:=HNSOperacio.text;

        if rgPlacePnIn.ItemIndex = 1 then
          begin
            if fileName <> '' then fileName := fileName + '_';
            fileName := fileName + lblPN.caption;
          end;

        if cbFileNameWithDate.checked then
         begin
          if fileName <> '' then fileName := fileName + '_';
          dateTimeToString(temp,'yyyymmdd', now);
          fileName := fileName + temp;
         end;

        if cbSeparateManAndAuto.checked then
        begin
          if fileName <> '' then fileName := fileName + '_';
          if cbService.Checked and cbService.visible then fileName := fileName + 'manual'
            else  fileName := fileName + 'automat';
        end;

        if fileName = '' then fileName := 'results';

        result := fileName + '.txt';
end;

function TfrmMain.getDateAndTimeFormat(): String;      //PM-25-0030
var
  selectedDateFormat, selectedTimeFormat : string;

begin
  selectedDateFormat := cbDateFormat.Items[cbDateFormat.ItemIndex];
  selectedTimeFormat := cbTimeFormat.Items[cbTimeFormat.Itemindex];

  if ContainsText(selectedDateFormat, 'ÉÉÉÉ') then
  begin
    selectedDateFormat := ReplaceStr(selectedDateFormat,'ÉÉÉÉ','yyyy');
    selectedDateFormat := ReplaceStr(selectedDateFormat,'HH','mm');
    selectedDateFormat := ReplaceStr(selectedDateFormat,'NN','dd');
  end;

  if ContainsText(selectedTimeFormat,'óó') then
  begin
    selectedTimeFormat := ReplaceStr(selectedTimeFormat,'mm','ss');
    selectedTimeFormat := ReplaceStr(selectedTimeFormat,'pp','mm');
    selectedTimeFormat := ReplaceStr(selectedTimeFormat,'óó','hh');
  end;

  result :=  selectedDateFormat +';' + selectedTimeFormat;

end;

//Mért értékek mentése
function TfrmMain.changeDecimalMark(s: string): string;  //PM-25-0030
var
  selectedDecimalMark: string;
begin
  selectedDecimalMark := cbDecimalMark.Items[cbDecimalMark.ItemIndex][1];
  if ContainsStr(s,'.') and (selectedDecimalMark = '.') then //ha az van benne ami kell
    begin Result := s; exit; end;                            //akkor csak simán visszatér az eredetivel
  if ContainsStr(s,',') and (selectedDecimalMark = ',') then //ha az van benne ami kell
    begin Result := s; exit; end;                            //akkor csak simán visszatér az eredetivel

  if not ContainsStr(s,'.') and (selectedDecimalMark = '.') then
     begin Result := AnsiReplaceStr(s,',',selectedDecimalMark); exit; end;

  if not ContainsStr(s,',') and (selectedDecimalMark = ',') then
     begin Result := AnsiReplaceStr(s,'.',selectedDecimalMark); exit; end;

end;

procedure TfrmMain.mert_mentesMind(Sender: TObject);
var
  PFName,FName,FName1:string;
  FilePathList : TStringArray;
  head,meret:ansistring;
  fh,i:integer;
  tempColor:TColor;
  TempSt:string;
  NotOk:boolean;
begin
        if cb3149.Checked then  S3150Mentes(nil);

        SaveAktTend(sender);

        NotOk:=false;
        MeresDt:=now;
        //dateTimeToString(TempSt,'dd.mm.yyyy;hh:mm:ss',MeresDt) ;
        dateTimeToString(TempSt,getDateAndTimeFormat(),MeresDt) ;

        //BrSn:=Audi2D;
        Audi2D:=ReplaceStr(Audi2D,'-','/');

        head:=TempSt+';'+Audi2D+';'+HNSgep1.Text+';';

        meret:='';
        for i:=1 to etabla.RowCount-1 do
           if etabla.RowHeights[i]>0 then
            if (etabla.cells[19,i]='N') then          //PM-25-0029
              begin
                 meret:=meret+ etabla.Cells[15,i]+';';
                 try
                   if strtoint(etabla.Cells[17,i])>1 then NotOk:=true;
                 except end;
              end
            else
              begin
                meret:=meret+ ';';                    //PM-25-0029
              end;

        meret:= changeDecimalMark(meret);     //PM-25-0030

        if NotOk then  head:=head+'1;'
                 else  head:=head+'0;';

        head:=head+meret+#13+#10;

        FName := getFileName();

        SetLength(FilePathList,4);

        FilePathList := getFilePaths();

        for i := 0 to 3 do
          begin
             if Length(FilePathList[i])>1 then
                  try

                      PFName:=FilePathList[i]+FName;;
                      if   DirectoryExists(ExtractFileDir(PFName))then
                        begin
                          if not fileexists(PFName)
                              then begin
                                  fh:= filecreate(PFName);
                              end
                              else  fh:=fileopen(PFName,fmopenWrite or fmShareDenyNone);
                          fileseek(fh,0,2);  //append Fájl végétől visszalép 0 byte-ot és onnan kezdi, tehát a végéről.
                          filewrite(fh,head[1],length(head));
                        end else
                        ShowMessage('Hiba!!  A '+ExtractFileDir(PFName)+' útvonal nem létezik!');

                   finally;
                      FileClose(fh);
                      if not (GetLastError=0) then MSG_DLG('M0149',M0149,mtError);      //#    Hiba az adatmentésben   !!!

                   end;
          end;



       //LPMsys feltöltés csak ha engedélyezve van és szervízmódban is engedélyezve van.
       if MySQL_Eng.Checked and ((not cbService.Checked) or cbLpmsysAtServiceMeas.Checked) then
          begin
               tempSt:= pnl_Meas_MsgPanel.Caption;
               TemPColor:=pnl_Meas_MsgPanel.Color;
               lblUzenet.Caption:=MSS('M0177',M0177);    //#  'Várakozás LPMSys-re!';
               pnl_Meas_MsgPanel.Color:=Sarga;
               pnl_Meas_MsgPanel.refresh;

               AudiNaplo_t16(Audi2D,AudiECode); //LPMSys feltöltés

               lblUzenet.Caption:=tempSt;
               pnl_Meas_MsgPanel.Color:=TemPColor;
          end;
end;

procedure TfrmMain.MindenMeretLatszik(Sender: TObject);
var
  i: integer;
begin

  if MindenMeret.Checked and not (Sender = nil) then
    for i := 1 to etabla.RowCount - 1 do
      etabla.RowHeights[i] := ETablah        //  et_Sor
  else
    for i := 1 to etabla.RowCount - 1 do                 //    et_Sor
    begin
      if (leftstr(etabla.cells[0, i], 1) = '!') or    //Hide
        (leftstr(etabla.cells[0, i], 1) = '#')       //Hide only for calibration show when wrong
        then
        etabla.RowHeights[i] := 0
      else
        etabla.RowHeights[i] := ETablah;
    end;
end;

procedure TfrmMain.diagramSPV(Sender: TObject);
var
  i: integer;
  s: string;
begin

  cbSensor.Items.Clear;
  cbSensor.Items.Append(' --- ');
  for i := 1 to 49 do
    cbSensor.Items.Append(SelSPV.Items[SelSPV.ItemIndex] + inttostr(i));

end;

procedure TfrmMain.diagram(Sender: TObject);
var
  i, k, off: integer;
  xx, z: real;
  a, b, c, d, e, f, m: real;
begin
//exit; //test

  k := cbSensor.ItemIndex;
  if k < 1 then
  begin
    imScope.Visible := false;
    Label25.visible := false;
    Label7.visible := false;
    checkbox2.visible := false;
    exit;
  end;

  cbSensor.Enabled := false;
  if CheckBox1.Checked then
    clrd(Sender);

  Label25.visible := true;
  Label7.visible := true;
  checkbox2.visible := true;

  with imScope do
  begin
    Visible := true;
    canvas.Pen.Color := clBlack;
    Canvas.MoveTo(0, 20);
    Canvas.TextOut(0, 0, inttostr(cbSensor.ItemIndex) + '  ' + cbSensor.Text + '              ');
    canvas.MoveTo(1, 200);

    k := k + SelSPV.ItemIndex * 50;

    for i := 1 to Mx do
    try
      dot(SFTabla[k, i] * 1000, i, clBlack);
    except
      ;
    end;

  end; //with image1 printer
  cbSensor.Enabled := true;
  imScope.Refresh;
end;

procedure TfrmMain.Dot(xx: real; i: integer; c: Tcolor);
var
  a: integer;
begin
  try
    if (abs(xx) > 1000) then
      imScope.canvas.Pen.Color := Piros//yellow
    else
    begin
      a := round(xx) * dx; //    *2
      imScope.Canvas.LineTo(i * 3, 200 - a);
      imScope.canvas.Pen.Color := c;
    end;
  except
    ;
  end;

end;

procedure TfrmMain.Nemtorol(Sender: TObject);
begin
  btnDolgTorles.Enabled := false;
  btnDolgTorles.Caption := misc('M0150', M0150);  //# 'törlés??'
end;

procedure TfrmMain.DTorles(Sender: TObject);
begin
  if D_torolni < 1 then
    exit;

//if not (MSG_DLG(misc('M0151',M0151,[D_tabla.cells[0,D_Torolni]]),mtconfirmation)=mrYes)  then exit;   //#   's%-t  töröljem?'
  if not (MSG_DLG('M0151', M0151, mtconfirmation) = mrYes) then
    exit;   //#   's%-t  töröljem?'


  D_tabla.RemoveRows(D_torolni, 1);
  D_tabla.rowcount := 100;
  D_torolni := -1;
  btnDolgTorles.caption := '';
  btnDolgTorles.Enabled := false;
end;

procedure TfrmMain.Clrd(Sender: TObject);
var
  i: integer;
begin
//Firkalva:=false;
  try
    with imScope do
    begin
      Canvas.FillRect(Rect(0, 0, width, height));

      canvas.Pen.Color := clSkyBlue;
      i := 20;
      while i < 400 do
      begin
        Canvas.MoveTo(0, i);
        Canvas.lineto(700, i);
        i := i + 20;
      end;

      i := 30;
      while i < 700 do
      begin
        Canvas.MoveTo(i, 0);
        Canvas.lineto(i, 400);
        i := i + 30;
      end;

  //0 um
      canvas.Pen.Color := clBlue;
      Canvas.MoveTo(700, 200);     //0um
      Canvas.LineTo(0, 200);

      Canvas.MoveTo(700, 200 - 100);     //50um
      Canvas.LineTo(0, 200 - 100);

      Canvas.MoveTo(700, 200 + 100);     //-50um
      Canvas.LineTo(0, 200 + 100);

    end;
  except
    ;
  end;
end;

procedure TfrmMain.CntTeszt(Sender: TObject);
begin
  increment_db(true);
end;

procedure TfrmMain.kilepClick(Sender: TObject);
begin
  close;
end;

procedure TfrmMain.etabla_jog(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
begin
  CanEdit := (ACol = 0) and (ARow > 0) and cbEditMeretNev.Checked;
  if CanEdit = true then
    exit;

  if not TablaSzerk.Checked then
    exit;

  if micropag.Visible then
  begin
    CanEdit := true;
    exit;
  end; // minden szerkeszthető

  case ACol of
    1..12:
      if etalong.Visible then
      begin
        CanEdit := true;
        exit;
      end; // minden szerkeszthető

    15:
      CanEdit := ((ARow > et_sor) and (ARow < et_sor + 1 + KeziS));

  end;
end;

procedure TfrmMain.user(u: integer);
var
  i: integer;
  KNullVisible: boolean;
begin
//
//
  try
    for i := 4 to 14 do
      etabla.ColWidths[i] := 0;
  except
    ;
  end;
  try
    for i := 19 to etabla.ColCount - 1 do
      etabla.ColWidths[i] := 0;
  except
    ;
  end;

  KNullVisible := true;

  btnSelejtTorles.Enabled := u > 0;

  etalong.Visible := false;
  Tabservice.TabVisible := false;
  Tabsensor.TabVisible := false;

  case u of
    0:
      begin
        Pagecontrol1.ActivePage := Tabbelep;
        tabmeres.TabVisible := false;
        Tabbeall.tabVisible := false;
        TabAtall.tabVisible := false;
        TabAtall.tabVisible := false;
        MLang_1.tabVisible := false;
        btnRCalibStart.Visible := true;
        btnStart.visible := false;
        btnKalibNull.Visible := false;

        btnSelejtTorles.Enabled := false;
        btnSLoad.Visible := false;

        MernokBox.Visible := false;

        exit;
      end;

  end;

  Pagecontrol1.ActivePage := Tabmeres;
  tabMeres.TabVisible := true;

  case u of      //operátor
    1:
      begin
        btnRCalibStart.Visible := false;
        cbService.Visible := false;
        micropag.Visible := false;  //07.09.15
        btnStart.visible := true;
        btnKalibNull.Visible := OperatorKalibNull.Checked and KNullVisible;

        etabla.Options := [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine];
      end;

    2:
      begin      //gépbeáálító
        btnRCalibStart.Visible := true;
        cbService.Visible:=true; //PPM

        micropag.Visible := true;
        btnStart.visible := true;

        TabAtall.tabVisible := true;
        Tabbeall.TabVisible := true;

        Tabservice.TabVisible := true;
        tabsensor.TabVisible := true;

        btnKalibNull.Visible := KNullVisible;

        JogCombo.Items.Clear;
        JogCombo.Items.Append('1.operator'); //+misc('M0134',M0134));   //#  'operátor'

        Tabbeall.TabVisible := true;
        for i := 0 to etabla.ColCount - 1 do
          etabla.ColWidths[i] := etw[i];

        SetETablaCW(80);

        etalong.Visible := true;

        etabla.Options := [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected, goColSizing, gorowsizing, goEditing, goThumbTracking];
      end;

    3:
      begin     //projekt mérnök
        btnRCalibStart.Visible := true;
        cbService.Visible:=true; //PPM

        btnStart.visible := false;
        micropag.Visible := true;
        TabAtall.tabVisible := true;
        Tabbeall.TabVisible := true;

        JogCombo.Items.Clear;
        JogCombo.Items.Append('1.operator'); //+misc('M0134',M0134));   //#  'operátor'
        JogCombo.Items.Append('2.technican'); //+misc('M0135',M0135));   //#  'gépbeállító'
        JogCombo.Items.Append('3.p.engineer'); //+misc('M0136',M0136));   //#  'p.mérnök'


        for i := 0 to etabla.ColCount - 1 do
          etabla.ColWidths[i] := etw[i];
        SetETablaCW(80);

        etalong.Visible := true;

        btnStart.visible := true;
        btnKalibNull.Visible := KNullVisible;

        MernokBox.Visible := true;
        Tabservice.TabVisible := true;
        tabsensor.TabVisible := true;
        btnSLoad.Visible := true;
        cbContMes.Visible := true;

        etabla.Options := [goFixedVertLine, goFixedHorzLine, goVertLine, goHorzLine, goDrawFocusSelected, goColSizing, gorowsizing, goEditing, goThumbTracking];

      end;
  end;

end;

procedure TfrmMain.rajzszamChange(Sender: TObject);
var
  i, k: integer;
  cl, AtAll: boolean;
  G, s: AnsiString;
begin

  dialog.rajzszam_info.Text := rajzszam.Text;

  lblPN.Caption := rajzszam.Text;

  RszKey := 'Par_' + lblPN.Caption;
  _LoadRPar(nil);

  lblPN.AutoSize := true;
  lblPN.AutoSize := False;
  lblPN.Width := lblPN.Width + 20; //méret beállítás

  VTM_File.Writeinteger('Valtozok', 'rajzszam', rajzszam.ItemIndex);
  VTM_File.WriteString('Valtozok', 'rajz', rajzszam.text);
  try
    S_tolt14(Sender);
  except
    ;
  end;
  try
    e_betolt(Sender);
  except
    ;
  end;

  FTUnit.Rajzszam := rajzszam.Text; //2021

  FTForm.btnBetoltesClick(nil);
  FTForm.P_LoadSheetClick(nil);

  kalkov(Sender);
end;

procedure TfrmMain.CopyDraw(Sender: TObject);
var
  x: integer;
  sf, df: string;
begin

  try
   //filenév konvenció ellenőrzés
    if (length(EditNewDraw.Text) < 1) then
    begin                             //filenév érvénytelen hiba
      ShowMessage(misc('M0156', M0156));          //#   'Hiba: Érvénytelen rajzszám!'
      exit;
    end;

   //létező rajz ellenőrzés
    for x := 0 to Rajzszam.Items.Count - 1 do
      if rajzszam.Items[x] = EditNewDraw.Text then
      begin                      //hiba már létezik
        ShowMessage(MSS('M0157', M0157, [EditNewDraw.Text]));      //#  'Hiba: A '+EditNewDraw.Text+' rajzszám már létezik!');    //#
        exit;
      end;

   //tábla másolás új néven
   //23.02.08.   s_mentes(sender);
    e_mentes(Sender);
   //rajz név mentés
    Rajzszam.Items.Append(EditNewDraw.Text);
    Rajzszam.Items.SaveToFile('Draws.txt');
    ShowMessage(MSS('M0158', M0158, [EditNewDraw.Text]));      //# 'A '+EditNewDraw.Text+' rajzszám létrehozva.');

  //formula mentés
    FTUnit.Rajzszam := EditNewDraw.Text;    //2021

    FTForm.btnMentesClick(nil);
    FTForm.P_SaveSheetClick(nil);

  //átállás mentés
    sf := rajzszam.Text + '.pdf';
    if FileExists(sf) then
    begin
      df := EditNewDraw.Text + '.pdf';
      CopyFile(PChar(sf), PChar(df), false);
    end;

  finally
    EditNewDraw.Text := '';
    FTUnit.Rajzszam := Rajzszam.Text;   //2021

    btnNewDrw.Enabled := false;
  end;
end;

procedure TfrmMain.FileNameCheck(Sender: TObject; var Key: Char);
begin
  if not (Key in ['a'..'z', 'A'..'Z', '0'..'9', '_', #8]) then
    Key := #0;
end;

procedure TfrmMain.FindLNG(Sender: TObject);
var
  sResult: TSearchRec;
  temp: string;
begin
  LangCombo.Items.Clear;
  LangCombo.Items.Append('- - -');
  if FindFirst(extractFileDir(application.exeName) + '\*.LNG', faAnyFile, sResult) = 0 then
  begin
    try
      repeat
        if (sResult.Attr and faDirectory) = 0 then
          LangCombo.Items.Append(ChangeFileExt(ExtractFileName(sResult.Name), ''));
      until FindNext(sResult) <> 0
    finally
      FindClose(sResult);
    end;
  end;
end;

procedure TfrmMain.edDarabCExit(Sender: TObject);
var
  h: real;
begin
  with Sender as TEdit do
  begin
    try
      h := strToFloatP(Text);
    except
      h := -1;
    end;

    if (h < 15) or (h > 40) then
    begin
      Text := '20,0';
      ShowMessage('Hibás  hőfok! (15~40C°)');
    end;
  end;

end;

procedure TfrmMain.EditNewDrawChange(Sender: TObject);
begin
  btnNewDrw.Enabled := length(EditNewDraw.Text) > 0;
end;

procedure TfrmMain.formcloseQuery(Sender: TObject; var CanClose: Boolean);
begin
  VTM_File.UpdateFile;
  CanClose := true;
end;

procedure TfrmMain.peek(Sender: TObject; Shift: TShiftState; X, Y: Integer);
var
  m: integer;
begin
  if CheckBox3.Checked then
    m := dx * 5
  else
    m := dx;

  label4.Caption := 'X: ' + inttostr((X) div 3);
  label7.Caption := inttostr((200 - Y) div m) + 'um';       // div 2
  label25.Caption := inttostr((cy - Y) div m) + 'um (ref:' + inttostr((200 - cy) div m) + 'um)';     //div 2
end;

procedure TfrmMain.origgo(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  cx := X;
  cy := Y;
end;

procedure TfrmMain.PageControl1Change(Sender: TObject);
begin
  Kbd_Panel.Visible := false;
end;

procedure TfrmMain.pnlUpdateHeaderInOutFileClick(Sender: TObject);    //PM-25-0030
var
  i: integer;
  fileName, filePath, fullPath : string;
  filePathList, filesPathsToUpdate: TStringArray;


begin
   //Módosítandó fájlok neveinek kigyűjtése beállításokból
   fileName := getFileName();

   //Módosítandó fájlok mappáinak útja beállításokból
   setLength(filePathList,4);
   filePathList := getFilePaths();

   //FullPath előállítása minden fájlkimenethez. fullPath = '' ha nincs használatban.
   setLength(filesPathsToUpdate, 4);
   for i := 0 to 3 do
    begin

      if filePathList[i] = '' then continue
        else fullPath := filePathList[i] + fileName;


      updateFileHeader(filePathList[i], fileName);

    end;

end;


function TfrmMain.rewriteFileHeader(currentContent: TStringArray): TStringArray;      //PM-25-0030
begin

  currentContent[0] := getNewFileHeader()+#13#10;
  result := currentContent;
end;


function TfrmMain.getNewFileHeader():string;                       //PM-25-0030
var
  i: integer;
  hdr : string;
begin
  hdr := 'Date;Time;PartID;CNC;Ok/Nok';
  for i := 1 to etabla.RowCount-1 do
    begin
      if length(etabla.Cells[0,i]) = 0 then continue;

      if (etabla.Cells[0,i][1] <> '!') and (length(etabla.Cells[0,i])<>0)  then hdr := hdr +';' + etabla.Cells[0,i];
    end;

  result := hdr;
end;

function TfrmMain.addFileHeader(currentContent: TStringArray): TStringArray;      //PM-25-0030
var
  i : integer;
  newContent : TStringArray;
begin
  if (length(currentcontent)= 1) and (currentContent[0] = '') then
    begin
      setLength(newContent, 1);
      newContent[0] := getNewFileHeader()+#13#10;
    end
  else
    begin
      setLength(newContent, length(currentContent)+1);
      newContent[0] := getNewFileHeader()+#13#10;
      for i := 1 to length(newContent) - 1 do  newContent[i] := currentContent[i-1];
    end;

  result := newContent;

end;

procedure TfrmMain.updateFileHeader(path, fileName: string);   //PM-25-0030
var
  fileHandler : integer; //A kernelben lérehozott fájl objektum azonosítására
  lines : TStringArray;
  fullPath : string;
begin
  fullPath := path + fileName;

  if not fileexists(fullPath) then
    begin
      fileHandler := filecreate(fullPath)
    end
  else
    begin
     //Olvasásra megnyit és nem zár ki mást
      fileHandler := fileOpen(fullPath, fmOpenRead or fmShareDenyNone);
    end;

  //Első sor oszlopainak számolása és puffer méret beállítása
  setLength(lines, csvHandler.rowsInFile(fileHandler));

  //Első sor beolvasása pufferbe
  lines := csvHandler.getLines(fileHandler);

  FileClose(fileHandler);
  if length(lines[0])<>0 then
    begin
      if lines[0][1] = 'D' then csvHandler.writeToFile(rewriteFileHeader(lines), path, fileName)
        else
          begin
              showmessage('B: ' + inttostr(length(lines)));
              csvHandler.writeToFile(addFileHeader(lines), path, fileName);
          end;
    end
  else
    begin
      showmessage('A: ' + inttostr(length(lines)));
      csvHandler.writeToFile(addFileHeader(lines), path, fileName);
    end;

end;



function TfrmMain.isHeaderExistInFile(fileHandler: integer): boolean; //PM-25-0030
var
  line : TStringArray;
begin
  line := csvHandler.getLine(fileHandler, 0);
  result := line[1] = 'D';
end;

procedure TfrmMain.pnl_Meas_BottomPanelResize(Sender: TObject);
begin
  image3.Left := (pnl_Meas_BottomPanel.Width - image3.Width) div 2;
end;

procedure TfrmMain.datMentes(Sender: TObject);
//ToDo: ezt majd meg kell nézni
var
  fi: file;
  fh, h: integer;
  dt: string;
begin
  dateTimeToString(dt, 'V21_mmdd_hhmmss', now);
  dt := FileNow + {dt+}'.dat';
  AssignFile(fi, dt);
  if not fileexists(dt) then
    RewRite(fi)
  else
  begin
    reset(fi);
    truncate(fi);
  end;
  closefile(fi);
  fh := FileOpen(dt, fmOpenWrite or fmShareDenyNone);
  filewrite(fh, Mx, sizeof(Mx));

  filewrite(fh, SFTabla[0, 0], sizeof(SFTabla)); //4+ (202x202)*8 byte
  Fileclose(fh);

  // Create an instance of the TZipForge class
  archiver := TZipForge.Create(nil);
  try
    with archiver do
    begin
      dateTimeToString(dt, 'yymmdd_hhmm', now);

      Filename := 'METRIX_'+EBNr+'_' + dt + '.zip';  // Set the name of the archive file we want to create
      OpenArchive(fmCreate);           // set Mode to fmCreate  fmreadwrite??
      BaseDir := eleresi_ut; //exepath;//'';

      AddFiles(dt);
      AddFiles('Stabla.dat');
      AddFiles('VTM.ini');
      AddFiles('*.cry');
      AddFiles('*Formula*.*');
      AddFiles('*_e3.dat');
      AddFiles('*_V20.dat');
      AddFiles('*Cal.dat');
      AddFiles('bugriport.dat');
      AddFiles('Draws.txt');
      AddFiles('*_PRG.*');
      AddFiles('Ptabla.dat');
      AddFiles('SB_Tabla.dat');
      AddFiles('*.LNG');
      AddFiles('DDDD.dat');
      AddFiles('*.SLNG');
      AddFiles('*.IO');
      AddFiles('PLC_RobotIO*.dat');
      CloseArchive();
    end;
  except
    on e: Exception do
    begin
      Writeln('Exception: ', e.Message);
      // Wait for the key to be pressed
      Readln;
    end;
  end;

end;

procedure TfrmMain.s_betoltcsere(Sender: TObject);
var
  i, Sen, Spoz: integer;
begin
  if not opendialog2.Execute then
    exit;

  i := FileOpen(opendialog2.FileName, fmOpenRead or fmShareDenyNone);
  if extractfileext(opendialog2.FileName) = '.dat' then
  begin
    fileread(i, Mx, sizeof(Mx));
    fileread(i, SFTabla[0, 0], sizeof(SFTabla));
    FTUnit.mx := Mx;

  end;

  label3.Caption := 'MX: ' + inttostr(Mx);
  Fileclose(i);

  Tx_timer.Enabled := false;

  try
    szamitas(2);
    ;
  except
    ;
  end;
  Tx_timer.Enabled := True;
  diagram(Sender);
end;

procedure TfrmMain.s_Load(Sender: TObject);
begin
  if not OpenDialog3.Execute then
    exit;
  try
    if fileexists(OpenDialog3.FileName) then
    begin
      LVDTTabla.Clear;
      LVDTTabla.LoadFromFile(OpenDialog3.FileName);
    end
    else
      MSG_DLG('M0050', M0050, mtError);     //#     'Hiba az kalibrációs adatok betöltésében!!!'

  except
    ;
  end;

  S_tolt14(nil);

end;

procedure TfrmMain.ujraszamit(Sender: TObject);
begin
  szamitas(2);
  xms(1000);      //??????
  LVDTTabla.Repaint;
  etabla.Repaint;
end;

procedure TfrmMain.MJelszoChange(Sender: TObject);
begin
  btnBelep.enabled := Length(edtPW.text) > 0;
end;

procedure TfrmMain.MJelszoKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = 13 then
    OKClick(Sender);
end;

procedure TfrmMain.MKilepes(Sender: TObject);
begin
  TabbelepShow(nil);
  user(0);
  user(1);
end;

procedure TfrmMain.Mment(Sender: TObject);
begin
  mert_mentesMind(nil);
end;

procedure TfrmMain.Mmteszt(Sender: TObject);
begin
  setMseq(50);
end;

procedure TfrmMain.KeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
   //TotmanControl(Sender, true);
  // ShowMessage('key on');
end;

procedure TfrmMain.KeyUP(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  //TotmanControl(Sender,false);
 //  ShowMessage('key off');
end;

procedure TfrmMain.MouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  //TotmanControl(Sender,true);
 // ShowMessage('mouse on');
end;

procedure TfrmMain.MouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  //TotmanControl(Sender,false);
 // ShowMessage('mouse off');
end;


procedure TfrmMain.HosszElhuzas_BE();
begin
  PLC_Set(O_HSzenzorEl);
end;

procedure TfrmMain.HosszElhuzas_KI();
begin
  PLC_ReSet(O_HSzenzorEl);
end;

procedure TfrmMain.TEMPGyakClr(Sender: TObject);
begin
  TEMPGyakdbCnt := 0;
  btnTEMPGyakClr.Caption := '0';
end;


procedure TfrmMain.btnTesztClick(Sender: TObject);
var
  message: String;
begin

end;


procedure TfrmMain.btnKeyClick(Sender: TObject);
var
  p: integer;
  f: TFont;
begin
  p := 1;
  if Sender = btnSaveKey then
  begin

    while p < edtMeterKey.RowCount do
    begin
      VTM_File.WriteString('MPars', 'P' + inttostr(p), edtMeterKey.Cells[1, p]);
      inc(p);
    end;
    ShowMessage('Figyelem!! Indítsd újra a programot!!');
    try
      S_tolt14(Sender);
    except
      ;
    end;
    try
      e_betolt(Sender);
    except
      ;
    end;
                   //  close;
                   //  Application.Terminate;
  end;

  try
    LVDT_sen := VTM_File.ReadInteger('MPars', 'P1', 18);
    edtMeterKey.Cells[1, 1] := IntToStr(LVDT_sen);
  except
  end;

  try
    TRow := VTM_File.ReadInteger('MPars', 'P2', 19);
    edtMeterKey.Cells[1, 2] := IntToStr(TRow);
  except
  end;

  try
    et_sor := VTM_File.ReadInteger('MPars', 'P3', 18);
    edtMeterKey.Cells[1, 3] := IntToStr(et_sor);
  except
  end;

  try
    RzSor := VTM_File.ReadInteger('MPars', 'P4', 14);
    edtMeterKey.Cells[1, 4] := IntToStr(RzSor);
  except
  end;

  try
    FOG_Sens := VTM_File.ReadInteger('MPars', 'P5', 1);
    edtMeterKey.Cells[1, 5] := IntToStr(FOG_Sens);
  except
  end;

  try
    p := VTM_File.ReadInteger('MPars', 'P6', 26);        //Mtabla rowHigh
    edtMeterKey.Cells[1, 6] := IntToStr(p);
    etabla.DefaultRowHeight := p;
    ETablah := p;
  except
  end;
  try
    p := VTM_File.ReadInteger('MPars', 'P7', 11);      //Mtabla font size
    edtMeterKey.Cells[1, 7] := IntToStr(p);
    f := etabla.Font;
    f.Size := p;
    etabla.Font := f;
  except
  end;
  try           //PM-25-0030
    p := VTM_File.ReadInteger('MPars', 'P8', 100);      //Mtabla merendo pontok szama
    edtMeterKey.Cells[1, 8] := IntToStr(p);
    mx_meresszam := p;
  except
  end;
  try           //PM-25-0030
    p := VTM_File.ReadInteger('MPars', 'P9', 1);      //Mtabla merendo fordulatok szama
    edtMeterKey.Cells[1, 9] := IntToStr(p);
    numberOfEdgesToMeas := p;
  except
  end;
  try           //PM-25-0030
    p := VTM_File.ReadInteger('MPars', 'P10', 2);      //Mtabla meres start ennyi lefuto el utan
    edtMeterKey.Cells[1, 10] := IntToStr(p);
    startEdgeForMeas := p;
  except
  end;

  FOG_sen0 := LVDT_sen;    //
  SensorTablaRowCnt := LVDT_sen + FOG_Sens + 1 + 2;

end;

procedure TfrmMain.MotorCntExit(Sender: TObject);
var
  x: integer;
begin

  try
    x := StrToInt(edtMCnt.Text);
  except
    x := 16;
  end;
  if (x < 6) or (x > 64) then
  begin
    MotorSpeed.Text := '6';
    x := 6;
    if Sender = MotorSpeed then
      SMes('M0202', 'A motor fordulat tartománya 6~64 lehet!!');
  end;

  edtMCnt.Text := IntToStr(x);

  MotorCntImp := x;

  if init then
    exit;
  VTM_File.WriteString('Valtozok', 'MotorMCnt', edtMCnt.Text);
end;

procedure TfrmMain.MotorSpeedExit(Sender: TObject);
var
  x: integer;
begin

  try
    x := StrToInt(MotorSpeed.Text);
  except
    x := 255;
  end;
  if (x < -100) or (x > 100) then
  begin
    MotorSpeed.Text := '100';
    x := 100;
    if Sender = MotorSpeed then
      SMes('M0201', 'A motor sebessége tartománya -/+100% lehet!!');
  end;

  MotorSpeed.Text := IntToStr(x);

  DCMotorSpeed := x and $ff;

  SetMotorSpeed(DCMotorSpeed);

  if init then
    exit;
  VTM_File.WriteString('Valtozok', 'MotorSpeed', MotorSpeed.Text);
end;

procedure TfrmMain.MotorSpeed2Exit(Sender: TObject);
var
  x: integer;
begin

  try
    x := StrToInt(MotorSpeed2.Text);
  except
    x := 255;
  end;
  if (x < -100) or (x > 100) then
  begin
    MotorSpeed2.Text := '100';
    x := 100;
    if Sender = MotorSpeed2 then
      SMes('M0201', 'A motor sebessége tartománya -/+100% lehet!!');
  end;

  MotorSpeed2.Text := IntToStr(x);

  DCMotorSpeed2 := x and $ff;

  SetMotorSpeed(DCMotorSpeed2);

  if init then
    exit;
  VTM_File.WriteString('Valtozok', 'MotorSpeed2', MotorSpeed2.Text);
end;

procedure TfrmMain.SetMotorSpeed(DCMSpeed: ShortInt);
var
  TE: Boolean;
begin
  TE := tx_timer.Enabled;
  TX_Timer.Enabled := false;
  sleep(10);
  PLCComm.WriteText('MD%' + ansichar(DCMSpeed));    //
  sleep(10);
  PLCComm.WriteText('MD%' + ansiChar(DCMSpeed));
  sleep(10);
  Tx_timer.Enabled := TE;
end;

///// setup

procedure TfrmMain.chkLogClick(Sender: TObject);
begin
  memo1.Lines.Clear;
  memo1.Visible := chkLog.Checked;
end;

procedure TfrmMain.CommNaploClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'CommNaplo', CommNaplo.checked);

end;

procedure TfrmMain.VilagitasClick(Sender: TObject);
begin
  if Vilagitas.checked then
    PLC_Set(O_Vilagitas)
  else
    PLC_ReSet(O_Vilagitas);
end;

procedure TfrmMain.VilagitasVanClick(Sender: TObject);
begin
  if VilagitasVan.checked then
    Vilagitas_BE()
  else
    Vilagitas_KI();
  if (Sender = nil) or init then
    exit;
  VTM_File.Writebool('Valtozok', 'VilagitasVan', VilagitasVan.checked);
end;

procedure TfrmMain.SvillogClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'SzenzorVillog', SVillog.Checked);
end;

procedure TfrmMain.KodHosszExit(Sender: TObject);
var
  x: integer;
begin
  try
    x := StrToInt(Kodhossz.Text);
  except
    ;
    x := 10;
  end;
  VTM_File.Writeinteger('Valtozok', rajzszam.text + '_KodHossz', x);

end;

procedure TfrmMain.KodMaskExit(Sender: TObject);
var
  x: integer;
  s: ansistring;
begin
  s := Kodmask.text;
  VTM_File.WriteString('Valtozok', rajzszam.text + '_KodMaszk', Kodmask.text);
  DCMin.KodMask := s;
end;

procedure TfrmMain.KodVegExit(Sender: TObject);
begin
  VTM_File.WriteString('Valtozok', rajzszam.text + '_KodVeg', Kodveg.Text);
end;

procedure TfrmMain.MatrixVanSetup(Sender: TObject);
begin
  DMCPanel.Visible := MatrixVanBox.checked;
  lblDmcStatic.Visible := MatrixVanBox.checked;
  lblDMC.Visible := MatrixVanBox.checked;
  grpDMC.Visible := MatrixVanBox.checked;
  if matrixvanbox.Checked then
    openDCM(Sender)
  else if SR600.Active then
    SR600.close;

  if True then
    if init then
      exit;

  VTM_File.Writebool('Valtozok', 'MatrixVan', MatrixVanBox.checked);
  SetupStatusPanel;    //Metrix

end;

procedure TfrmMain.SJ220VanSetup(Sender: TObject);
begin

  SJ220Panel.Visible := SJ220VanBox.checked;
  MituParamPanel.visible := SJ220VanBox.checked;
  ErdessegGroup.Visible := SJ220VanBox.Checked;
  GroupBoxMitutoyo.Visible := SJ220VanBox.checked;  //??
  if SJ220VanBox.Checked then
    OpenSJ220(Sender);

  if init then
    exit;

  //VTM_File.Writebool('Valtozok', 'SJ220Van', SJ220VanBox.checked);
  SetupStatusPanel;    //Metrix

end;

procedure TfrmMain.Matrix10sec(Sender: TObject);
begin
  if init then exit;
  VTM_File.Writebool('Valtozok', 'Matrix10sec', MatrixTimer.checked);
  VTM_File.Writebool('Valtozok', 'KulsoMeretMax', KulsoMeretTimer.checked);
  VTM_File.WriteString('Valtozok', 'KulsoMeretsec', edtKMeretErvenyes.Text);
  KMeretMax:=VTM_File.ReadInteger('Valtozok', 'KulsoMeretsec', 20);
  edtKMeretErvenyes.Text:=IntToStr(KMeretMax);

end;

procedure TfrmMain.NegyTizedesClick(Sender: TObject);
begin
  if init then
    exit;
  FTForm.Dec4.Checked := Negytizedes.checked;
  VTM_File.Writebool('Valtozok', 'Negytizedes', Negytizedes.checked);
end;

procedure TfrmMain.WatchDogClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'MIdoFelugyelet', WatchDog.checked);

end;

procedure TfrmMain.MinatekerekPozclick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'MintakerekFelugyelet', MintakerekPozicio.checked);
  VTM_File.Writebool('Valtozok', 'NincsFogutes', NincsFogutes.checked);
  VTM_File.Writebool('Valtozok', 'NincsZegerFigyeles', NincsZegerFigyeles.checked);

end;

procedure TfrmMain.OperatorKalibNullClick(Sender: TObject);
begin
  btnKalibNull.Visible := OperatorKalibNull.Checked;
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'OperatorKalibNull', OperatorKalibNull.checked);

end;

procedure TfrmMain.OpChange(Sender: TObject);
begin
  VTM_File.WriteString('Valtozok', 'Gyartosor', HNSSor.text);
  VTM_File.WriteString('Valtozok', 'Gep1', HNSGep1.text);
  VTM_File.WriteString('Valtozok', 'Gep2', HNSGep2.text);
  VTM_File.WriteString('Valtozok', 'Gep3', HNSGep3.text);
  VTM_File.WriteString('Valtozok', 'Gep4', HNSGep4.text);
  VTM_File.WriteString('Valtozok', 'Operacio', HNSOperacio.text);

 // fejlec;
end;

procedure TfrmMain.etelonEllclk(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'EtalonEll', EtalonEll.checked);
end;

procedure TfrmMain._SaveRPar(Sender: TObject);
begin
  Uzenet_seq := -1;

  DMC_OK := false;

  //  if Sender=cbKeziKod then
  //       begin

  LTHSnrPanel.Visible := cbKeziKod.Checked;

  //       end;

  if init or Init2 then exit;

  RszKey := 'Par_' + lblPN.Caption;

  VTM_File.WriteString(RszKey, 'EtalonID', EtalonID.text);
  VTM_File.WriteString(RszKey, 'ValMinID', ValMinID.text);
  VTM_File.WriteString(RszKey, 'ValMaxID', ValMaxID.text);

  VTM_File.Writebool(RszKey, 'EtalonEll', EtalonEll.checked);
  VTM_File.WriteString(RszKey, 'Kalib_ervenyes', Kalibgyak.Text);
  VTM_File.WriteString(RszKey, 'KalibPerc_ervenyes', KalibgyakPerc.Text);
  VTM_File.WriteBool(RszKey, 'KalibPerc', cbKPerc.Checked);
  VTM_File.Writebool(RszKey, 'KeziKod', cbKeziKod.checked);

  VTM_File.Writebool(RszKey, 'AlsoMintaEllenozrzes', AlsoMintaEllenorzes.checked);
  VTM_File.Writebool(RszKey, 'FelsoMintaEllenozrzes', FelsoMintaEllenorzes.checked);
  VTM_File.Writebool(RszKey, 'ValidalasIsmetles', ValidalasIsmetles.checked);
  VTM_File.WriteString(RszKey, 'ValidMinGyak', ValMinGyak.Text);
  VTM_File.WriteString(RszKey, 'ValidMaxGyak', ValMaxGyak.Text);
  SJ220VanSetup(Sender);
  VTM_File.Writebool(RszKey, 'SJ220Van', SJ220VanBox.checked);

  VTM_File.WriteString(RszKey, 'ErdessegGyak1', ErdessegGyak1.Text);
  VTM_File.WriteString(RszKey, 'ErdessegGyak2', ErdessegGyak2.Text);
  VTM_File.WriteString(RszKey, 'ErdessegGyak3', ErdessegGyak3.Text);
  VTM_File.WriteInteger(RszKey, 'ValidMindbCnt', 0);


  VTM_File.WriteString(RszKey, 'HK_Alfa1000', edtHKAlfa.Text);
  VTM_File.Writebool(RszKey, 'TEMPGyakON', cbTEMPGyak.Checked);
  VTM_File.WriteString(RszKey, 'TEMPGyakdb', edtTEMPGyak.Text);
  VTM_File.WriteBool(RszKey, 'AutoLogOut', cbAutoLogout.Checked);   //PM-25-0021

  TEMPGyakdb:=VTM_File.Readinteger(RszKey, 'TEMPGyakdb', 1) ;//def. minden darab
  edtTEMPGyak.Text:= inttostr( TEMPGyakdb);

end;

procedure TfrmMain._LoadRPar(Sender: TObject);
var
  x: integer;
begin
  if (Sender <> nil) or Init2 then
    exit;

  init2 := true;

  RszKey := 'Par_' + lblPN.Caption;

  EtalonID.text := VTM_File.ReadString(RszKey, 'EtalonID', 'Etalon_ID');
  ValMinID.text := VTM_File.REadString(RszKey, 'ValMinID', 'ValMin_ID');
  ValMaxID.text := VTM_File.ReadString(RszKey, 'ValMaxID', 'ValMax_ID');

  EtalonEll.checked := VTM_File.Readbool(RszKey, 'EtalonEll', true);
  cbKeziKod.checked := VTM_File.readbool(RszKey, 'KeziKod', false);

//  edtSNr.Text := '';
//  _SaveRPar(Sender);  //set visible akt panel


  Kalibralni := VTM_File.ReadInteger(RszKey, 'Kalib_ervenyes', 100);
  Kalibgyak.Text := IntToStr(Kalibralni);

  KalibgyakPerc.Text := VTM_File.ReadString(RszKey, 'KalibPerc_ervenyes', '60');
  cbKPerc.Checked := VTM_File.ReadBool(RszKey, 'KalibPerc', false);

  AlsoMintaEllenorzes.checked := VTM_File.Readbool(RszKey, 'AlsoMintaEllenozrzes', false);
  FelsoMintaEllenorzes.checked := VTM_File.Readbool(RszKey, 'FelsoMintaEllenozrzes', false);
  ValidalasIsmetles.checked := VTM_File.Readbool(RszKey, 'ValidalasIsmetles', false);

  x := VTM_File.ReadInteger(RszKey, 'ValidMaxGyak', 100);
  ValMaxGyak.Text := IntToStr(x);

  x := VTM_File.readInteger(RszKey, 'ValidMinGyak', 100);
  ValMinGyak.Text := inttostr(x);

  SJ220VanBox.checked := VTM_File.Readbool(RszKey, 'SJ220Van', false);
  SJ220VanSetup(Sender);

  ErdessegdbCnt1 := VTM_File.ReadInteger(RszKey, 'ErdessegGyak1', 100);
  ErdessegGyak1.Text := inttostr(ErdessegdbCnt1);
  btnClErdesseg1.Caption := ErdessegGyak1.Text;

  ErdessegdbCnt2 := VTM_File.ReadInteger(RszKey, 'ErdessegGyak2', 100);
  ErdessegGyak2.Text := inttostr(ErdessegdbCnt2);
  btnClErdesseg2.Caption := ErdessegGyak2.Text;

  ErdessegdbCnt3 := VTM_File.ReadInteger(RszKey, 'ErdessegGyak3', 100);
  ErdessegGyak3.Text := inttostr(ErdessegdbCnt3);
  btnClErdesseg3.Caption := ErdessegGyak3.Text;

  ValidMindbCnt := VTM_File.ReadInteger(RszKey, 'ValidMindbCnt', 0);
  btnClValMin.Caption := inttostr(ValidMindbCnt);
  ValidMaxdbCnt := VTM_File.ReadInteger(RszKey, 'ValidMaxdbCnt', 0);
  btnClValMax.Caption := inttostr(ValidMaxdbCnt);

  edtHKAlfa.Text := VTM_File.ReadString(RszKey, 'HK_Alfa1000', '22,7');

  cbTEMPGyak.Checked:=VTM_File.Readbool(RszKey, 'TEMPGyakON',false );

  edtTEMPGyak.Text:=VTM_File.ReadString(RszKey, 'TEMPGyakdb', '1') ;//def. minden darab
  cbAutoLogout.Checked:=VTM_File.Readbool(RszKey, 'AutoLogOut',false );   //PM-25-0021

  NaploTablaedit_OP1.Text := VTM_File.ReadString(RszKey, 'Table_OP1', 't0210200');  //'SQL' >> RszKey   2024.12.02
  NaploTablaedit_OP2.Text := VTM_File.ReadString(RszKey, 'Table_OP2', 't0210002');  //'SQL'
  NaploTablaedit_OP3.Text := VTM_File.ReadString(RszKey, 'Table_OP3', 't0210003');  //'SQL'
  NaploTablaedit_OP4.Text := VTM_File.ReadString(RszKey, 'Table_OP4', 't0210004');  //'SQL'

  cbEmCounting.checked := VTM_File.ReadBool('Valtozok', 'EmSzamlalasVan', true);
  edtEmCount.Text := VTM_File.ReadString('Valtozok', 'EmSzamlalas', '3');


  init2 := false;

end;

procedure TfrmMain.KalibgyakExit(Sender: TObject);
begin
  VTM_File.WriteString(RszKey, 'Kalib_ervenyes', Kalibgyak.Text);
end;

procedure TfrmMain.ValidMinClear(Sender: TObject);
begin
  ValidMindbCnt := 0;
  btnClValMin.Caption := '0';
  VTM_File.WriteInteger(RszKey, 'ValidMindbCnt', 0);
end;

procedure TfrmMain.ValidMinGyakExit(Sender: TObject);
begin
  VTM_File.WriteString(RszKey, 'ValidMinGyak', ValMinGyak.Text);
end;

procedure TfrmMain.sQLConnectMent(Sender: TObject);
begin
  VTM_File.WriteString('Valtozok', 'SQLConnect', EditSQLTime.text);
end;

procedure TfrmMain.SQLEngClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.WriteBool('Valtozok', 'SQLEngedelyezve', SQLEng.Checked);
end;

procedure TfrmMain.Mentkeres(Sender: TObject);
var
  s: ansistring;
begin
  if (length(ment2.text) > 1) and not (RightStr(Ment2.Text, 1) = '\') then
    Ment2.Text := ment2.Text + '\';
  VTM_File.WriteString('Valtozok', 'MNaplo2', ment2.text);

  if (length(ment3.text) > 1) and not (RightStr(Ment3.Text, 1) = '\') then
    Ment3.Text := ment3.Text + '\';
  VTM_File.WriteString('Valtozok', 'MNaplo3', ment3.text);

  if (length(ment4.text) > 1) and not (RightStr(Ment4.Text, 1) = '\') then
    Ment4.Text := ment4.Text + '\';
  VTM_File.WriteString('Valtozok', 'MNaplo4', ment4.text);

  VTM_File.writebool('Valtozok', 'MeresNaplo2', MNaplo2.checked);
  VTM_File.writebool('Valtozok', 'MeresNaplo3', MNaplo3.checked);
  VTM_File.writebool('Valtozok', 'MeresNaplo4', MNaplo4.checked);
  VTM_File.writeInteger('Valtozok', 'DatumFormatum', cbDateFormat.ItemIndex);
  VTM_File.writeInteger('Valtozok', 'IdoFormatum', cbTimeFormat.ItemIndex);
  VTM_File.writeInteger('Valtozok', 'Tizedesjel', cbDecimalMark.ItemIndex);
  VTM_File.writeBool('Valtozok', 'AutomatManualKulon', cbSeparateManAndAuto.checked);
  VTM_File.writeBool('Valtozok', 'DatumFajlNevbe', cbFileNameWithDate.checked);
  VTM_File.writeBool('Valtozok', 'OperacioFajlNevbe', cbFileNameWithOperation.checked);
  VTM_File.writeInteger('Valtozok', 'rajzszamHelye', rgPlacePnIn.ItemIndex);

  SetupStatusPanel;
end;

procedure TfrmMain.ValidMaxClear(Sender: TObject);
begin
  ValidMaxdbCnt := 0;
  btnClValMax.Caption := '0';
  VTM_File.WriteInteger('Valtozok', 'ValidMaxdbCnt', 0);
end;

procedure TfrmMain.ValidMaxGyakExit(Sender: TObject);
begin
  VTM_File.WriteString('Valtozok', 'ValidMaxGyak', ValMaxGyak.Text);
end;

procedure TfrmMain.EdessegGyakExit(Sender: TObject);
begin
  VTM_File.WriteString('Valtozok', 'ErdessegGyak1', ErdessegGyak1.Text);
  VTM_File.WriteString('Valtozok', 'ErdessegGyak2', ErdessegGyak2.Text);
end;

procedure TfrmMain.KodkezelesVanClk(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'KodkezelesVan', KodkezelesVan.checked);
end;

procedure TfrmMain.cbForbidStartWithoutWpClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'InditasCsak_dbvel', cbForbidStartWithoutWp.checked);
end;

procedure TfrmMain.CsakAjtoZarvaClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'Ajtozarva', CsakAjtoZarva.checked);
end;

procedure TfrmMain.szFelugyeletclick(Sender: TObject);
begin
  if Sender = SzFelugyelet then
    VTM_File.Writebool('Valtozok', 'SzenzorFelugyelet', SzFelugyelet.checked);
end;

procedure TfrmMain.MultiLNGPanel(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'MultiLNGEn', cbSetMultilang.Checked);
  pnLNG.Visible := cbSetMultilang.Checked;
end;

procedure TfrmMain.AutLNGClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'AutLNGEn', cbAutLNG.Checked);
end;

procedure TfrmMain.TouchEnClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'TouchEn', TouchEn.Checked);
end;

///setup

procedure TfrmMain.TouchKeyDrawKey(Sender: TObject; Key: TAdvTouchKeyItem; Canvas: TCanvas; Down: Boolean; Rect: TRect; var DefaultDraw: Boolean);
begin
  Canvas.Brush.Color := clYellow;
end;

procedure TfrmMain.tpLogOutChange(Sender: TObject);   //PM-25-0021
var
  year, month, day, h, m, s, ms : Word;
  date : TDateTime;

begin
//  date := Now;
//  DecodeDate(date, year, month, day);
//  DecodeTime(date, h, m, s, ms);
//  tpLogOut.Time:= EncodeDate(2000, 1, 1) + EncodeTime(h,0,0,0);

end;

procedure TfrmMain.Label54Click(Sender: TObject);
begin
  RxErrCnt := 0;
  Label54.Caption := 'RxErrCnt:0';
end;

procedure TfrmMain.ClearMotorCnt(Sender: TObject);
begin
  MotorCTemp := 1;
  MotorLHCnt := 0;
  lblMotorCnt.caption := '0';
  Form5.ClearMCnt := false;
  Form5.lblMotorCnt.Caption := '0';
end;

procedure TfrmMain.resetAllOutpts();
var
  leszorito: boolean;
begin
  PLC_OutPut.OutBits := 0;
  FFKi();
  resetReadyToRobot();
  PLC_set(O_Vilagitas);
   //Vilagítás bit
//  if lblFF.Visible then
//    FFKi();    //FF KI bit
//
//  if VilagitasVan.Checked or Vilagitas.Checked then
//    PLC_Set(O_Vilagitas); //Vilagítás bit

//   SetMotorSpeed(0);
//  Motor_KI();


end;

procedure TfrmMain.SaveAktGep(Sender: TObject);
var
  t: dword;
  OldCNC: integer;
begin
  try
    t := GetTickCount;
    SaveAktTend(Sender);
  finally
  end;
end;
//

procedure TfrmMain.SelCNC(NewCNC: integer);
begin
  try
    AktCNC := NewCNC;

    case AktCNC of
      2:
        begin
          lblCNC.Caption := HNSGep2.text;
          lblDolgozo.Caption := Akt_dolgkod;
          SQLtabla := NaploTablaedit_OP2.Text;

          btnStop.Color:= neutralBGRND;
          btnStop.ColorTo:= neutralFontColor;
          btnStart.Color:= neutralBGRND;
          btnStart.ColorTo:= neutralFontColor;


        end;

    else
      begin
        lblCNC.Caption := HNSGep1.text;
        lblDolgozo.Caption := Akt_dolgkod;
        SQLtabla := NaploTablaedit_OP1.Text;
        AktCNC := 1;

        btnStop.Color:= neutralBGRND;
        btnStop.ColorTo:= neutralFontColor;

        btnStart.Color:= selectedStartBGRND;
        btnStart.ColorTo:= selectedStartBGRND;
      end;
    end;

   {  Ez lassította, még nem tudom mire kellett
    if cbRszTabla.Checked then SQLtabla:=Label13.Caption+'_'+SQLtabla;    //2024.11.29.

    if AudiLog1.Active then
    begin
      AudiLog1.SQL.Clear;
      AudiLog1.SQL.Append('SELECT * FROM ' + SQLtabla + ' order by id desc ' + NaploLIMIT.Text); //17.04.16.
      AudiLog1.Active := True;
    end;

    grAktTabla.Caption := 'LPMSys ' + SQLtabla + ' naplótábla';

    try
      AudiLog1.SQL.Clear;
      AudiLog1.SQL.Append('SELECT * FROM ' + SQLtabla + ' order by id desc ' + NaploLIMIT.Text);

      AudiConnection.Connected := true;
      if AudiConnection.Connected and not AudiLog1.active then
        AudiLog1.Active := true;
    except
      ;
    end;

    etabla.colcount := 25;    //!!!!
    etabla.rowcount := TRow;

    if not MindenMeret.Checked then
      MindenMeretLatszik(nil);

    label13.Caption := Rajzszam.Text;
    LoadAktTend(nil);
      }
  finally
  end;

end;

procedure TfrmMain.Etabla_Hint(Sender: TObject; ARow, ACol: Integer; var hintstr: string);
begin
  hintstr := '';
  if etabla.ColWidths[2] > 0 then
    exit;
  if ACol > 0 then
    exit;
  if ARow < 1 then
    exit;
  hintstr := 'Max: ' + Etabla.Cells[2, ARow] + #10 + #13 + 'Min: ' + Etabla.Cells[3, ARow];     // #
end;

procedure TfrmMain.Memo1DblClick(Sender: TObject);
begin
  memo1.Lines.Clear;
end;

procedure TfrmMain.Ment4Exit(Sender: TObject);
begin
 //!!!!if (length(mentcpk.text)>1) and not(RightStr(Mentcpk.Text,1)='\') then  Mentcpk.Text:=mentcpk.Text+'\';
end;

procedure TfrmMain.ShiftTend;
var
  i, k: integer;
begin

  for i := 1 to et_sor do
  begin
    try
      for k := 10 downto 2 do
        tend[i, k] := tend[i, k - 1];    //siftelés

//            tend[i,1]:=strToFloatP(etabla.Cells[16,i]) / strToFloatP(Etabla.Cells[3,i]);
      tend[i, 1] := strToFloatP(etabla.Cells[16, i]) / strToFloatP(Etabla.Cells[2, i]);

      if tend[i, 1] > 0.9 then
        tend[i, 1] := 0.9;
      if tend[i, 1] < -0.9 then
        tend[i, 1] := -0.9;
    except
      ;
    end;
  end;
  etabla.Refresh;

end;

procedure TfrmMain.Show2020Click(Sender: TObject);
begin
//DLG2020.ShowModal;
end;

procedure TfrmMain.ShowFormula(Sender: TObject);
begin
  FTForm.Dec4.Checked := Negytizedes.checked;
  FTForm.Show;
  FtForm.WindowState := wsNormal;
end;

procedure TfrmMain.ShowHelp(Sender: TObject);
var
  helpfile: string;
begin
  helpfile := eleresi_ut + rajzszam.Text + '.pdf';
  if FileExists(helpfile) then
  begin
    frmWebHelp.Caption := 'Átállási utasítás  ' + helpfile;
    frmWebHelp.wbHelp.Offline := true;
    frmWebHelp.wbHelp.Silent := True;
    //frmWebHelp.wbHelp.
    frmWebHelp.wbHelp.Navigate(helpfile + '#toolbar=0');
    frmWebHelp.Show;

  end
  else
    ShowMessage('A ' + helpfile + ' hiányzik!!');

end;

procedure TfrmMain.Tendencia(Sender: TObject; Canvas: TCanvas; ACol, ARow: Integer; AState: TGridDrawState; ARect: TRect; Printing: Boolean);
var
  a, c, x, origo, er: integer;
  w, k, t, s, min, max: real;
begin
  try

    if (etabla.RowHeights[ARow] < 1) then
      exit;

    if (ACol < 1) or (ARow < 1) then
      exit;

    case ACol of

      17:  //********** garfikus eredmény **********2020 min-max csere
        begin
          if (etabla.RowHeights[ARow] < 1) or (ARow >= Etabla.RowCount) or (ARow < 1) then
            exit;   //  et_sor+KeziS

          Canvas.Brush.Color := clyellow;
          k := (ARect.Right - ARect.Left);
          origo := (ARect.Left + ARect.Right) div 2;
          t := 0;
          s := 0;
          try
            try
              min := strToFloatP(Etabla.Cells[3, ARow])
            except
              ;
              min := 0;
            end;
            if min > 0 then
              min := 0;

            t := (k / (strToFloatP(Etabla.Cells[2, ARow]) - min));     //gyártási tűrés
          except
            ;
          end;

          try
            s := t * strToFloatP(etabla.cells[16, ARow]);      //eltérés, hiba
          except
            ;
          end;

          Canvas.Pen.Width := 1;
//    canvas.Brush.Color := Zold ;

          if etabla.Cells[17, ARow] = '*' then
            Canvas.Brush.Color := $00F4D704
          else
          try
            er := strtoint(etabla.Cells[17, ARow]);
            case er of
              0:
                Canvas.Brush.Color := Zold; //Zold;//zold;
              1:
                Canvas.Brush.Color := Sarga; //clYellow;//sarga;
              2..5:
                Canvas.Brush.Color := Piros; //clRed;//piros;        //2:  canvas.Brush.Color:=Vevopiros;
            end;
          except
            ;
            if etabla.Cells[17, ARow] = '*' then
              Canvas.Brush.Color := $00F4D704  // skyBlue??
            else
              Canvas.brush.Color := Feher; //clwhite;
          end;

          if min = 0 then
            s := (s / 2);  //skála felezés

          s := 0.8 * s + origo;  //0.9
          if s + 10 < ARect.Left then
            s := ARect.Left + 10;
          if s > ARect.Right then
            s := ARect.Right;

          Canvas.Rectangle(origo, ARect.Top + 5, round(s), ARect.bottom - 5);

          Canvas.pen.Color := clblack;
          Canvas.MoveTo(origo, ARect.Top + 2);
          Canvas.LineTo(origo, ARect.bottom - 2);

          Canvas.MoveTo(origo - round(k * 0.4), ARect.Top + 2); //-0.8
          Canvas.LineTo(origo - round(k * 0.4), ARect.bottom - 2);

          Canvas.MoveTo(origo + round(k * 0.4), ARect.Top + 2); //+0.8
          Canvas.LineTo(origo + round(k * 0.4), ARect.bottom - 2);
          exit;
        end;

      18:   //16: 07.09.15
        begin
          try

            a := round((ARect.Bottom - ARect.Top) / 2);
            w := (ARect.right - ARect.Left) / 9;

            x := 0;

            Canvas.pen.Color := clSilver;
            for c := 1 to 10 do                         //Osztás
            begin
              Canvas.MoveTo(ARect.left + x, ARect.TOP); //
              Canvas.LineTo(ARect.left + x, ARect.Bottom); //
              x := round(x + w);
            end;

            Canvas.MoveTo(ARect.left, ARect.TOP + a); //
            Canvas.LineTo(ARect.Right, ARect.top + a); //

            if odd(ARow) then
              Canvas.pen.Color := Piros //clred
            else
              Canvas.pen.Color := clblue;

            x := 0;
            Canvas.moveto(ARect.left + x, ARect.bottom - round(a * (tend[ARow, 1] + 1)));
            for c := 1 to 10 do
            begin
              Canvas.lineTo(ARect.left + x, ARect.bottom - round(a * (tend[ARow, c] + 1))); //
              x := round(x + w);
            end;
          except
            ;
          end;

          exit;

        end;

    end;
  finally
  end;

end;

//csak próbához kell!!!!!
procedure TfrmMain.tendShift(Sender: TObject);
var
  i, k: integer;
begin

  for i := 1 to et_sor do        //26= 2013.08.22
  begin
    try
      for k := 10 downto 2 do
        tend[i, k] := tend[i, k - 1];    //siftelés

//            tend[i,1]:=strToFloatP(etabla.Cells[16,i]) / strToFloatP(Etabla.Cells[3,i]);   //14.09.02. ?????
      tend[i, 1] := strToFloatP(etabla.Cells[16, i]) / strToFloatP(Etabla.Cells[2, i]);   //14.09.02. ?????

      if tend[i, 1] > 0.9 then
        tend[i, 1] := 0.9;
      if tend[i, 1] < -0.9 then
        tend[i, 1] := -0.9;
    except
      ;
    end;
  end;
  etabla.refresh;
end;

procedure TfrmMain.etalon_meres(Sender: TObject);
var
  s: string;
begin
  if K_seq > 0 then exit;

  K_seq := 1;

  lblKalib.caption := Misc('M0161', M0161);   //#  'Kalibrálás';

  //2024.11.29.
 // if not(lblKalib.Color =Piros) then
      begin
        edtEtalonC.Text:='  ,  ';
        edtDarabC.Text:='  ,  ';
      end;

  lblKalib.Color := Piros;

  kalibralni := 0;   //kalibralás következik;

  s := EtalonID.text;
end;

procedure TfrmMain.Testkm(Sender: TObject);
begin
  szamitas(1);
  minosit;
end;

procedure TfrmMain.DevBoxMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  if Button = MBLEFT then
  begin
    releaseCapture;
    DevelopBox.perform(WM_SYSCOMMAND, $F012, 0);
  end;

end;

procedure TfrmMain.D_keypress(Sender: TObject; var Key: Char);
begin
  D_menteni := true;
  if Key = #8 then
    exit;

end;

procedure TfrmMain.d_ment(Sender: TObject);
begin
  if D_menteni = false then
    exit;

  D_menteni := false;
  if not (Sender = DolgMentes) then
    if MSG_DLG('M0163', M0163, mtConfirmation) <> mrYes then
      exit;   //#  'Mentsem a dolgozó táblát?'

  d_kodol;
  d_tabla.SaveToBinFile('DDDD.dat');
  d_kodol;
end;

procedure TfrmMain.d_kodol;
var
  s: string;
  r: integer;
begin
  for r := 1 to d_tabla.RowCount do
  begin
    s := d_tabla.Cells[0, r];
    kodol(s);
    d_tabla.Cells[0, r] := s;  //user
    s := d_tabla.Cells[1, r];
    kodol(s);
    d_tabla.Cells[1, r] := s;  //név
    s := d_tabla.Cells[2, r];
    kodol(s);
    d_tabla.Cells[2, r] := s;  //jog
    s := d_tabla.Cells[3, r];
    kodol(s);
    d_tabla.Cells[3, r] := s;  //pw

  end;
end;

procedure TfrmMain.kodol(var s: string);
var
  i: integer;
begin
  for i := 1 to length(s) do
    s[i] := chr((ord(s[i])) xor ($0a + i));
end;


procedure TfrmMain.kalkov(Sender: TObject);
begin
 // ShowMessage('Kalibrálást törölte: '+TButton(sender).Caption);

btnKalibralas.Enabled:=false;    //!!!!

K_seq:=0;

ErdessegC1(sender);
ErdessegC2(sender);
ErdessegC3(sender);

etalon_meres( sender);
btnKalibralas.Enabled:=true;
end;

procedure TfrmMain.KalibralasNullazas(Sender: TObject);
var
en:boolean;
begin

  en:=btnKalibNull.Enabled;
  btnKalibNull.Enabled:=false;

  FTForm.KalibralasNull(nil);

  e_mentes(Sender);
  k_seq := 0;
  uz0 := 0; //ready
  if cbEtalonDiagram.Checked then
    EtalLogAppend(Sender);

 btnKalibNull.Enabled:=en;
end;



procedure TfrmMain.kalkov_OK(Sender: TObject);   //csak próbához
begin
  kalibralva; // óránként kalibrálni
  k_seq := 0;
end;

procedure TfrmMain.KapcsOKClick(Sender: TObject);
begin
  KapcsNOK.Visible := (Sender = KapcsOk);
  KapcsOK.Visible := not KapcsNOK.Visible;
  StatusPanel.visible := kapcsNok.Visible;

end;

procedure TfrmMain.D_tablaClick(Sender: TObject);
begin
  D_menteni := true;
end;

procedure TfrmMain.D_tablaClickCell(Sender: TObject; ARow, ACol: Integer);
begin
  D_menteni := true;
  btnDolgTorles.Caption := misc('M0164', M0164) + D_tabla.Cells[0, ARow];                    //#   'Törlés:'
  btnDolgTorles.Enabled := true;
  D_torolni := ARow;
end;

procedure TfrmMain.D_tablaGetEditorType(Sender: TObject; ACol, ARow: Integer; var AEditor: TEditorType);
begin
  if (ARow > 0) and (ACol = 2) then
  begin
    AEditor := edCustom;
    ;//edComboList;
    D_tabla.EditLink := JogCombo;
  end;

  if (ARow > 0) and (ACol = 4) then
  begin
    AEditor := edCustom;
    ;//edComboList;
    D_tabla.EditLink := LangCombo;
  end;
end;

procedure TfrmMain.D_tablaIsPasswordCell(Sender: TObject; ARow, ACol: Integer; var IsPassword: Boolean);
begin
  if ((ACol = 3) and (ARow > 0)) then
    IsPassword := true
  else
    IsPassword := false;
end;

procedure TfrmMain.s_null(Sender: TObject);
var
  x: integer;
begin
  for x := 1 to S_beall.RowCount - 1 do
    sx_null(x);
end;

procedure TfrmMain.Sx_null(r: integer);
var
  x: real;
begin
  try
    x := strToFloatP(s_beall.Cells[1, r]) + strToFloatP(s_beall.Cells[2, r]);
  except
    ;
    x := 0;
  end;
  s_beall.Cells[2, r] := format('%1.2f', [x]);
  s_beall.Cells[1, r] := '0,0';
end;

procedure TfrmMain.s_to_at(Sender: TObject);
var
  x, m1, m2: real;
begin

  SorPt := 1;
  Xto_at15(-(micron[1] + micron[2]));   // D1
  Xto_at15(-(micron[3] + micron[4]));   // D2
  Xto_at15(-(micron[5] + micron[6]));   // D3
  Xto_at15(-(micron[7] + micron[8]));   // D4
  Xto_at15(-(micron[9] + micron[10]));   // D5
  Xto_at15(-(micron[11] + micron[12]));   // D6

  Xto_at15((micron[15] - micron[13]));   // L1
  Xto_at15((micron[14] + micron[15]));   // L2
  Xto_at15((micron[16] - micron[15]));   // L3
  Xto_at15(-(micron[17] + micron[15]));   // L4
  Xto_at15((micron[17] - micron[18]));   // L5

  Xto_at15(micron[19]);   // D7


end;

procedure TfrmMain.Xto_at15(x: real);
begin
  try
    s_beall.Cells[1, sorPt] := format('%1.1f', [x - strToFloatP(s_beall.Cells[2, sorPt])]);    //1.2f
  except
    ;
    s_beall.Cells[1, sorPt] := '??';
  end;
  inc(sorPt);
end;

procedure TfrmMain.Prb(Sender: TObject);
begin
  ujraszamit(Sender);
end;

procedure TfrmMain.prbMXClick(Sender: TObject);
begin
  if prbMX.Checked then
    Mx := 0
  else
    RPuffTo_um;

  FTUnit.mx := Mx; /////
end;

procedure TfrmMain.meretszerk(Sender: TObject);
begin
  if cbEditMeretNev.Checked then
    etabla.FixedCols := 0
  else
    etabla.FixedCols := 1;
end;

procedure TfrmMain.Timer3Timer(Sender: TObject);
begin
  timer3.Enabled := False;
  etabla.Refresh;

  cbRobotRun.Checked := true;
  TX_Timer.Enabled := true;

end;

procedure TfrmMain.timerTestTimer(Sender: TObject);
begin
  timerTest.Enabled := false;
end;

////////// szenzor és robot
procedure TfrmMain.OpenLVDT(Sender: TObject);
var
  s, s1, s2: string;
  sa: AnsiString;
  p: integer;
begin
  try
    TX_Timer.Enabled := false;
    Label15.Caption := '-';
    Label15.Color := Piros;

  //  fejlec;


    LVDTComm.Close;
    LVDTComm.DeviceName := LVDTDevName.Text;
    LVDTComm.Open;

    if Sender = btnOpenLVDT then
      VTM_File.WriteString('Mentes', 'LVDTPort', LVDTComm.DeviceName);
    label75.Caption := misc('M0165', M0165); // 'open';                //#


    LVDTComm.CTS;       //port ellenőrzés
    if LVDTComm.active and (GetLastError = 0) then
    begin
      Label15.Color := Zold;

      LVDTComm.PurgeReadWrite;
      s := 'vvvv';
      LVDTComm.WriteBuf(s[1], 4);
      sleep(40);
      LVDTComm.ReadBuf(s[1], 4);
      s := LVDTComm.ReadText;
      Label15.Caption := s; //+#$0d+#$0a;
      sa := RightStr(s, 3); //rsz mask
      if LeftStr(sa, 2) = '0G' then
        ADSerial := sa;

          {
          s2:= LosProjekt +'  '+PVer;
          p:=Pos(']',s2);
          s1:= ' SNr:'+sa+']';
          //ShowMessage(s1);

          if (p>0)and (Pos('SNr:',s)>0) then
              begin
                s:=leftStr(s2,p-1) + s1 + midstr(s2,p+1,100);  //ShowMessage(s);
                frmMain.Caption:=s;
                lblTitle.Caption:= frmMain.Caption
              end;

        }

          //Edit3.Text:=Label15.Caption;
//          s:='????';
//          LVDTComm.WriteBuf(S[1], 4);
//          sleep(40);
//          LVDTComm.ReadBuf(S[1], 4);
//          s:=LVDTComm.ReadText;
//          Label15.Caption:=Label18.Caption+s;

         //if (pos('V2.',lblPLCSt.Caption)>1)and (pos('PLC2416',lblPLCSt.Caption)>1)    then  lblPLCSt.Color:=Zold;

          //lblCOM1.Caption:='opened';
    end;

  finally
    TX_Timer.Enabled := true;
  end;

end;

procedure TfrmMain.OpenRobot(Sender: TObject);
var
  s: ansistring;
  x: boolean;
begin

  x := Tx_timer.Enabled;
  Label78.Caption := misc('M0166', M0166); // 'closed';           //#
  RobotComm.Close;
  RobotComm.DeviceName := RobotDevName.Text;
  RobotComm.Open;

  if Sender = button20 then
    VTM_File.WriteString('Mentes', 'RobotPort', RobotComm.DeviceName);

  try
    RobotComm.cts;       //port ellenőrzés

    if RobotComm.active and (GetLastError = 0) then
      RobotPanel.Color := Zold
    else
    begin
      RobotPanel.Color := Piros;
      Tx_timer.Enabled := x;
      exit;
    end;
  except
    ;
  end;

  Label78.Caption := 'opened';

  //verzió beolvasás
  RobotComm.WriteText('vvvv');
  sleep(50);
  if RobotComm.ReadBufUsed > 3 then
    s := RobotComm.ReadText
  else
    s := 'not respond';
  label76.Caption := s;

  label76.Color := Piros;
  if (pos('RobotIO', s) > 1) and (pos('V2.', s) > 1) then
    label76.Color := Zold;
  if (pos('V2.0', s) > 1) then
    label76.Color := Piros;  //régi io
  if (pos('V2.1', s) > 1) then
    label76.Color := Sarga;  //régi io
  if (pos('V2.2', s) > 1) then
    label76.Color := Sarga;  //régi io


  Sleep(100);
  RobotComm.WriteText('T1T1');
  Sleep(50);

  Tx_timer.Enabled := x;

end;

procedure TfrmMain.OpenSJ220(Sender: TObject);
var
  s: ansistring;

  x: boolean;
begin
  try

    x := Tx_timer.Enabled;
    label23.Caption := 'open ??';

    if Sender = Button10 then
      VTM_File.WriteString('Mentes', 'SJ220Port', SJ220DevName.text);
    SJ220DevName.text := VTM_File.readString('Mentes', 'SJ220Port', 'COM1');

    SJ220.close;
    SJ220.devicename := SJ220DevName.text;

    SJ220.open;
    SJ220.SetDTR(true);  //SJ220-hoz kell, 210-hez nem kellet.
    SJ220.SetRTS(true);  //SJ220-hoz kell, 210-hez nem kellet.
    try
      SJ220.cts;       //port ellenőrzés

      if SJ220.active and (GetLastError = 0) then
        SJ220Panel.Color := Zold
      else
      begin
        SJ220Panel.Color := Piros;
        Tx_timer.Enabled := x;
        exit;
      end;
    except
      ;
    end;

    SJ220.WriteText('RDSJ 00'#$0D);
    sleep(50);

    if (SJ220.ReadBufUsed > 3) then
    begin

      label24.Caption := 'Modell: ';
      setlength(s, 100);
      SJ220.ReadBuf(s[1], 2);       //ok  nincs cr!!
      s := SJ220.ReadText;
//      ShowMessage(s);
      setlength(s, 3);

      label24.Caption := s;
      if s = '000' then
        label24.Caption := label24.Caption + ' Standard'
      else if s = '001' then
        label24.Caption := label24.Caption + misc('M0167', M0167)      //#  ' Kereszttapintású'
      else if s = '002' then
        label24.Caption := label24.Caption + misc('M0168', M0168);     //#  ' Tapintó-visszahúzású'


      label23.Caption := misc('M0169', M0169);    //#   'open OK'
    end;

  finally
    Tx_timer.Enabled := x;
  end;

end;

procedure TfrmMain.OpenNyomas(Sender: TObject);
var
  x: boolean;
  SNr: ansistring;
begin

  x := Tx_timer.Enabled;
  Tx_timer.Enabled := false;
  lblPressSt.Caption := '-';
  lblPressSt.Refresh;
  sleep(50);
  PressComm.Close;
  PressComm.DeviceName := PModulDevName.Text;
  PressComm.Open;

  if Sender = btnOpenNyomas then
    VTM_File.WriteString('Mentes', 'NyomasModulPort', PressComm.DeviceName);

  PressComm.WriteText('sSN*');
  sleep(50);
  PressComm.Readbuf(szemet[1], 999); //szemet

  PressComm.WriteText('vvvv');
  sleep(50);
  lblPressSt.Caption := PressComm.ReadText;

  PressComm.WriteText('sSN*');
  sleep(50);
  SNr := PressComm.ReadText;
  lblPressSt.Caption := lblPressSt.Caption + ' SN:' + SNr;

  if (pos('PSensor8', lblPressSt.Caption) > 1) then
    lblPressSt.Color := Zold;

  PressComm.Readbuf(szemet[1], 999); //szemet

  lblPressCOM.Caption := 'open';
  Tx_timer.Enabled := x;

end;

procedure TfrmMain.ButtonClosePLCClick(Sender: TObject);
begin
  PLCComm.Close;
  lblCOM1.caption := misc('M0165', M0165); // 'closed';             // #
  lblCOM1.color := clbtnface;
  lblPLCSt.Caption := '----';
end;

procedure TfrmMain.CloseDCM(Sender: TObject);
begin
  SR600.Close;
  label50.Caption := misc('M0166', M0166); // 'closed';            // #
end;

procedure TfrmMain.CloseLVDT(Sender: TObject);
begin
  LVDTComm.Close;
  label75.Caption := misc('M0166', M0166);     // 'closed';       // #
  Label15.Caption := '';
  Label15.Color := Sarga;
end;

procedure TfrmMain.ClosePress(Sender: TObject);
begin
  PressComm.Close;
  lblPressCOM.Caption := misc('M0166', M0166); // 'closed';       // #
  lblPressSt.Caption := misc('M0174', M0174); //  'Type:?';       //#
end;

procedure TfrmMain.CloseRobot(Sender: TObject);
begin
  RobotComm.Close;
  label78.Caption := misc('M0166', M0166);   // 'closed';        // #
end;

procedure TfrmMain.CloseSJ220(Sender: TObject);
begin
  SJ220.Close;
  label23.Caption := misc('M0166', M0166);     // 'closed';        // #
  label24.Caption := misc('M0174', M0174);     // 'Type:?';
end;

procedure TfrmMain.FOGProc(sender: TObject; FSen: integer);
var
  Sen: integer;
  FVal: Real;
begin
  Sen := FOG_sen0 + FSen;
  with sender as TFOG21 do
  begin
    Comm1RxChar(nil, 0);    //ha van Last

    FVal := AktVal;

    if ((HS = 2) or (prbMX.Checked)) and (Mx < Mx_meresszam) then
    begin
      r_puff[Sen, Mx + 1] := round(FVal * 1000); // namo meter;
      SFTabla[Sen, Mx + 1] := (FVal * m_const[Sen] - z_const[Sen]) / 1000; //m
    end
    else
    begin
      SBar.Panels[2].Text := 'FSen mode:' + inttostr(ModeGroupe.ItemIndex);
      LVDTTabla.Cells[1, Sen] := formatFloat('0.0', FVal); //um
      LVDTTabla.Cells[2, Sen] := formatFloat('0.0', FVal * m_const[Sen] - z_const[Sen]);   //um
    end;
  end;
end;

procedure TfrmMain.TXStartM(Sender: TObject);
var
  tempSt: ansistring;
  CTime: DWord;
  TemPpColor: Tcolor;
  Sen: integer;
  Temp: real;
  minuts: integer;
begin
  try
    TX_Timer.Enabled := false;

    CTime := gettickCount;
    Label53.caption := inttostr(CTime - CKTimer) + 'ms';
    CKTimer := CTime;

    // az összes port animációhoz használjuk
    if TikTak = '/' then
      TikTak := '\'
    else
      TikTak := '/';
    inc(BlinkCnt);     //validálás villogó
    if BlinkCnt > 10 then
      BlinkCnt := 0;

    if StopbtnBlink then
      if (BlinkCnt > 4) then
      begin
        btnStop.Width := 145;
        btnStop.Height := 45;
        PLC_set(O_LedSG);

      end
      else
      begin
        btnStop.Width := 140;
        btnStop.Height := 40;
        PLC_Reset(O_LedSG);
      end;



//
    minuts := Trunc(now * 24 * 60);
    if (getMseq() = 1) and cbCont1min.Checked and (NextMeasureMin <= minuts) then
    begin
      NextMeasureMin := minuts + 1;
      btnStart.Click;
    end;

    if PageControl1.ActivePage = Tabservice then
    begin
      inc(PortRef);
      if portRef > 10 then
      try
        PortRef := 0;
        PortList.Items.Clear;
        PLCComm.GetComPortNames(ComPorts);
        PortList.Items.Assign(ComPorts);
      finally
      end;
    end;

    if DMCPanel.Visible then
    try
      SR600.CTS;       //port ellenőrzés
      if SR600.active and (GetLastError = 0) then
      begin
        DMCPanel.Color := Zold;
        if (SR600.ReadBufUsed > 0) then
        begin
          DMC2.color := clOlive;
          DMC3.color := clOlive;
        end;
      end
      else
        DMCPanel.Color := Piros;
    except
      ;
    end;

/////////////Mitutoyo SJ220
    if SJ220Panel.Visible then
    try
      SJ220.CTS;       //port ellenőrzés
      if SJ220.active and (GetLastError = 0) then
      begin
        SJ220Panel.Color := Zold;
        SJ220_IN;
      end
      else
        SJ220Panel.Color := Piros;
    except
      ;
    end;
//////////////////////////////////////////////////

    if PModulVan.Checked then
    try
      PressComm.CTS;       //port ellenőrzés
      if PressComm.active and (GetLastError = 0) then
        Press
      else
        NyomasPanel.Color := Piros;

        AirSupplyPanel.Visible := (BlinkCnt > 4) and not isAirSupplyAboveMin(); // PM-25-0030
//      AirSupplyPanel.Visible := (BlinkCnt > 4) and PLCOut(O_LevegoBE); //     PLCOut(O_LevegoBE);

      if AirSupplyPanel.Visible and Robotmod then
      begin
        Robotmod := false;
        RobotInfoRefresh;
        btnStop.Enabled := true;   //????
        btnStart.Enabled := false;
                  //m_seq:=104;
      end;
    except
      ;
    end;

    if AirGModulVan.Checked then
    try
      AirgageComm.CTS;       //port ellenőrzés
      if AirgageComm.active and (GetLastError = 0) then
        Airgage
      else
        AirgagePanel.Color := Piros;
    except
      ;
    end;

    if cbTKomp.Checked and TMPEnabled.Checked then
    try
      TMPComm.CTS;       //port ellenőrzés
      if TMPComm.active and (GetLastError = 0) then
      begin
        TempPanel.Color := zold; //TMP
      end
      else
        TempPanel.Color := Piros;

      lblStTMP.Color := TempPanel.Color;
    except
      ;
    end;

    if cbPLCDirect.Checked then
      PLC_OutPut.OutBits := PLC_DirectOut;
    try
      PLC_IN23;
    except
      ;
    end;         //A port állapot és a plc out itt van kezelve

    if grpFOG1COM.Visible then
    try
      FOG1.Comm1.CTS;       //port ellenőrzés
      if FOG1.Comm1.active and (GetLastError = 0) then
      begin
        FOGPanel.Color := Zold;
        FOGProc(FOG1, 1);

      end      //FOG feldolgozás
      else
        FOGPanel.Color := Piros;
    except
      ;
    end;

    if grpFOG2COM.Visible then
    try
      FOG2.Comm1.CTS;       //port ellenőrzés
      if FOG2.Comm1.active and (GetLastError = 0) then
        FOGProc(FOG2, 2)      //FOG feldolgozás
      else
        FOGPanel.Color := Piros;
    except
      ;
    end;

    if GroupBoxLVDT.Visible then
    try
      LVDTComm.CTS;       //port ellenőrzés
      if LVDTComm.active and (GetLastError = 0) then
        LVDT
      else
        LVDTPanel.Color := Piros;
    except
      ;
    end;

    if PLC_RxOk then
    try
      PLC_proc(Sender);
    except
      ;
    end;

    if ClickTimer > 0 then
    begin
      Dec(ClickTimer);
      ZoldClick := false;
      PirosClick := false;
    end;

    if KulsoMeretTimer.Checked and   D18Merve.Visible then
    begin
       if KMeretTimer>0 then Dec(KMeretTimer);
       if KMeretTimer<1 then D18Merve.Visible:=false;
    end;



    if BlinkCnt = 0 then
    begin
      RefCalDisp;

      if Micropag.Visible then
      begin
        m_S.Caption := 'mseq:' + inttostr(getMseq());
        k_S.caption := 'Ks:' + inttostr(k_seq);
        M_S2.Caption := m_s.caption;
        lblStopSeq.Caption := 'Stsq:' + inttostr(Stop_seq);
        lblFErr.Caption := 'FErr:' + inttostr(Fhiba);
      end;
    end;

    if Robotengedelyezve.Checked then
    begin
      Robot;

          //Auto restart
      if AutoRestart.Checked and (RobotPanel.Color = Piros) then
      begin
        inc(RobotAktiv);
        if RobotAktiv > 6 then
        begin
          RobotAktiv := 0;
          RobotComm.Close;
          RobotComm.Open;
        end;
      end;
    end;



//Nagyító kezelés
    if (nagyito1.Checked) and (pagecontrol1.ActivePage = Tabsensor) then
      case AktTabla of
        1:
          Nagyito_ablak.Label1.Caption := LVDTTabla.CurrentCell;
        2:
          Nagyito_ablak.Label1.Caption := S_beall.CurrentCell;
        3:
          Nagyito_ablak.Label1.Caption := NyomasTabla.CurrentCell;
        4:
          Nagyito_ablak.Label1.Caption := AirGTabla.CurrentCell;

      else
        Nagyito_ablak.Label1.Caption := '---';
      end;

////////////////////////////

    if (PLCPanel.Color = Zold) and (LVDTPanel.Color = Zold) and (not RobotPanel.Visible or (RobotPanel.Color = Zold)) then
      ADTimer := 0;

    if CommNaplo.Checked then
    begin
      //RNaplo
      tempSt := '- - - - - ';
      case PLCPanel.Color of
        Zold:
          tempSt[1] := 'Z';
        Sarga:
          tempSt[1] := 'S';
        Piros:
          tempSt[1] := 'P';
      else
        tempSt[1] := '-';
      end;

      case LVDTPanel.Color of
        Zold:
          tempSt[3] := 'Z';
        Sarga:
          tempSt[3] := 'S';
        Piros:
          tempSt[3] := 'P';
      else
        tempSt[3] := '-';
      end;

      {$ifDef RobotIF}
      case RobotPanel.Color of
        Zold:
          tempSt[5] := 'Z';
        Sarga:
          tempSt[5] := 'S';
        Piros:
          tempSt[5] := 'P';
      else
        tempSt[5] := '-';
      end;
      {$endif}

      case DMCPanel.Color of
        Zold:
          tempSt[7] := 'Z';
        Sarga:
          tempSt[7] := 'S';
        Piros:
          tempSt[7] := 'P';
      else
        tempSt[7] := '-';
      end;

      case LPMPanel.Color of
        Zold:
          tempSt[9] := 'Z';
        Sarga:
          tempSt[9] := 'S';
        Piros:
          tempSt[9] := 'P';
      else
        tempSt[9] := '-';
      end;

      if not (tempSt = ComStatus) then
      begin
        ComStatus := tempSt;
        Robotnaplo(nil);
      end;
    end;

    if AudiConnection.Connected then
      LPMPanel.Color := Zold
    else
      LPMPanel.Color := Piros;

  finally
    CheckErros;
    TX_Timer.Enabled := true;
  end;
end;

procedure TfrmMain.Press;
var
  c: integer;
begin
  try
    if PressComm.ReadBufUsed = 18 then
    begin
      NyomasPanel.Caption := 'PMod.' + TikTak;
      NyomasPanel.Color := Zold;
      PressComm.ReadBuf(PressPuff.A5, 18);    //
      if (PressPuff.A5 and $ff) = $A5 then
      begin
        PressComm.WriteText('aaaa');
        inc(Pcnt);
        if pcnt > AVGn then
          pcnt := 1;

        OffsetTemp := cbOffsetNull.Enabled;

        for c := 1 to 8 do
        begin
          NyomasTabla.Cells[2, c] := PSAvg(c);
          if OffsetTemp then
            NyomasTabla.Cells[5, c] := Format('%1.4f', [PSOffset[c]]);
        end;

        if OffsetTemp then
        begin
                       //PTablaMentes(nil);
          btnPTablaMentes.Visible := true;
          cbOffsetNull.Checked := false;
          OffsetTemp := false;
        end;
        exit;
      end;
    end;

  except
    ;
  end;

  sleep(10);
  PressComm.Readbuf(s[1], 999); //szemet
  PressComm.WriteText('aaaa');

end;

function TfrmMain.PSAvg(Sen: integer): string;
var
  c: integer;
  PVal, hist: real;
begin
  PSP[Sen, Pcnt] := PressPuff.PS[Sen];

  PVal := 0;
  for c := 1 to AVGn do
    PVal := PVal + PSP[Sen, c];     //summ 8
  PVal := PVal / AVGn / 1000;   //mBar to Bar
  if cbOffsetNull.Checked then
    PSOffset[Sen] := PVal - 1;

  PVal := PVal - PSOffset[Sen];      //offset Bar

  if cbOffsetNull.Checked or (abs(PVal - DISPL[Sen]) > 0.015) then
    DISPL[Sen] := PVal  //újérték
  else
    PVal := DISPL[Sen];   //regi érték

  PVal := PVal - 1.000;   //relativ nyomás
  PAkt[Sen] := PVal;
  Result := Format('%1.2f', [PVal]);

end;

procedure TfrmMain.PTablaMentes(Sender: TObject);
begin
  btnPTablaMentes.Visible := false;
  if MessageDlg('Biztosan akarod menteni a nyomástáblát??', mtConfirmation, [mbyes, mbno], 0) <> mrYes then
    exit;
  NyomasTabla.SaveToFile(eleresi_ut + 'PTabla.dat');
end;

procedure TfrmMain.PTablaMinMax(Sender: TObject);
var
  PS: integer;
  p: real;
begin
  for PS := 1 to 8 do
  begin
    try
      PSmin[PS] := strToFloatP(NyomasTabla.Cells[3, PS]);
    except
      ;
      PSmin[PS] := 0;
    end;

    try
      PSmax[PS] := strToFloatP(NyomasTabla.Cells[4, PS]);
    except
      ;
      PSmax[PS] := 0;
    end;

    try
      PSOffset[PS] := strToFloatP(NyomasTabla.Cells[5, PS]);
    except
      ;
      PSOffset[PS] := 0;
    end;

        //if Sender<>nil then
        //   begin
    NyomasTabla.Cells[3, PS] := format('%8.2f', [PSmin[PS]]);
    NyomasTabla.Cells[4, PS] := format('%8.2f', [PSmax[PS]]);
    NyomasTabla.Cells[5, PS] := format('%8.4f', [PSOffset[PS]]);
        //   end;
   ///     ShowMessage(format('%8.2f',[ PSmin[PS]])+'    '+format('%8.2f',[ PSmax[PS]])+'  '+format('%8.2f',[ PSOffset[PS]]));


  end;
end;

//////AIRGAGE

procedure TfrmMain.AirgTabla_mzOff(Sender: TObject);
var
  PS: integer;
  p: real;
begin
  for PS := 1 to 12 do
  begin
    try
      Airg_m[PS] := strToFloatP(AirGTabla.Cells[4, PS]);         //m betoltes
    except
      ;
      Airg_m[PS] := 0;
    end;
    AirGTabla.Cells[4, PS] := format('%8.1f', [Airg_m[PS]]);

    try                                                      // z
      Airg_z[PS] := strToFloatP(AirGTabla.Cells[5, PS]);
    except
      ;
      Airg_z[PS] := 0;
    end;
    AirGTabla.Cells[5, PS] := format('%8.1f', [Airg_z[PS]]);

    try                                                       //szenzor offset
      AirgOffset[PS] := strToFloatP(AirGTabla.Cells[6, PS]);
    except
      ;
      AirgOffset[PS] := 0;
    end;
    AirGTabla.Cells[6, PS] := format('%8.1f', [AirgOffset[PS]]);
  end;

  try                                                       //szenzor offset
    AirgOffset[14] := strToFloatP(AirGTabla.Cells[6, 14]);
  except
    ;
    AirgOffset[14] := 0;
  end;
  AirGTabla.Cells[6, 14] := format('%8.1f', [AirgOffset[14]]);

  try                                                       //szenzor offset
    AirgOffset[15] := strToFloatP(AirGTabla.Cells[6, 15]);
  except
    ;
    AirgOffset[15] := 0;
  end;
  AirGTabla.Cells[6, 15] := format('%8.1f', [AirgOffset[15]]);

end;

function TfrmMain.AirgageAvg(Sen: integer): string;
var
  c: integer;
  PVal, hist: real;
begin

  AirgP[Sen, AgPcnt] := AirGPuff.PS[Sen];
  PVal := 0;
  for c := 1 to 10 do
    PVal := PVal + AirgP[Sen, c];     //summ 8
  PVal := PVal / 10;   //mBar

  AirgSAvg[Sen] := PVal; //szenzor avg

  if AirgOffsetEnabled then
  begin
    AirgOffset[Sen] := PVal;
    AirGTabla.Cells[6, Sen] := format('%8.1f', [AirgOffset[Sen]]);
  end;

  PVal := PVal - AirgOffset[Sen];      //offset Bar

  if AirgOffsetEnabled or (abs(PVal - AirgDISPL[Sen]) > 1.5) then
    AirgDISPL[Sen] := PVal  //újérték
  else
    PVal := AirgDISPL[Sen]; //regi érték

  Result := Format('%1.1f', [PVal]);
end;

procedure TfrmMain.Airgage;
var
  Sen, RxCnt, Pmx: integer;
  s: string;
  PRef, um: real;
  p: SmallInt;
begin
  RxCnt := 42;

  AirGageComm.ReadBuf(AirGPuff.A5, 10);       //
  AirGageComm.ReadBuf(AirGPuff.PS[14], 4);    //szenzor csere
  AirGageComm.ReadBuf(AirGPuff.PS[15], 2);    //szenzor csere
  AirGageComm.ReadBuf(AirGPuff.PS[14], 2);    //szenzor csere

  AirGageComm.ReadBuf(AirGPuff.PS[1], 24);    //


  if (HS = 2) or (prbMX.Checked) then
  begin
    for Sen := 1 to 16 do
      Air_puff[Sen, Mx] := AirGPuff.PS[Sen];  //mBar??

    if (AirGageComm.ReadBufUsed > 0) or ((AirGPuff.A5 and $ff) <> $A5) then
    begin
      sleep(10);
      AirGageComm.ReadBuf(Szemet[0], 999);
    end;
    AirgageComm.WriteText('aaaa');

    exit;
  end;

  if (AirGageComm.ReadBufUsed > 0) or ((AirGPuff.A5 and $ff) <> $A5) then
  begin
    sleep(10);
    AirGageComm.ReadBuf(Szemet[0], 999);
    AirgageComm.WriteText('aaaa');
    exit;
  end;

  for Sen := 1 to 16 do
    AirGPuff.PS[Sen] := AirGPuff.PS[Sen] - 1000;  //mBar??


  AirSt.Caption := inttostr(AirGPuff.PWM * 295 div AirGPuff.PSetPoint) + '%';

  AirGageComm.ReadBuf(Szemet[0], 999);
  AirgageComm.WriteText('aaaa');

  AirgagePanel.Caption := 'Airg.' + TikTak;
  AirgagePanel.Color := Zold;

  if (AirGPuff.PS[15]) > 2000 then
    ValveSt.Color := Sarga;

  if (AirGPuff.LATC and $04) > 0 then
  begin
    ValveSt.Color := Zold;
    ValveSt.Caption := misc('M0178', M0178); // 'BE';    //#
  end
  else
  begin
    ValveSt.Color := Sarga;
    ValveSt.Caption := misc('M0179', M0179); // 'KI';   //#     misc(
  end;

  inc(AgPcnt);
  if AgPcnt > 10 then
    AgPcnt := 1;     // átlaghoz

  AirgOffsetTemp := AirgOffsetEnabled;

  for Sen := 1 to 16 do
    AirGTabla.Cells[2, Sen] := AirgageAvg(Sen);     //PS1-12

  if AirgOffsetTemp then
  begin
    AirgOffsetEnabled := false;
    AirGTabla.SaveToFile(eleresi_ut + 'AirgageTabla.dat');
  end;

  try
    PRef := 2000 / AirgDISPL[15];
  except
    ;
    PRef := 1.0
  end;
  PRef := (1 - 0.15) * PRef + 0.15 * PRef * PRef;

//  Ptoum;
  PTank := AirgDISPL[15];
  for Sen := 1 to 12 do
  try
    um := 9999;
    um := Ptoum(Sen, AirgDISPL[Sen]);
  finally
    ;
    micron[Sen] := um;
    AirGTabla.Cells[3, Sen] := format('%1.1f', [um]); // um
  end;

end;

function TfrmMain.Ptoum(sensor: integer; px: real): real;
begin
  try
// gyökös fv  https://experttoolsonline.com/danfoss/orifice_calculator
    if cbPtoum_Sqrtfv.checked then
    try
      result := -Airg_m[sensor] * Sqrt(PTank / px - 1) - Airg_z[sensor]
    except
      ;
      result := -Airg_z[sensor];
    end   //2021.07.03 függvény
    else
      result := -Airg_m[sensor] * (PTank / px - 1) - Airg_z[sensor];    //2021.07.03 függvény


  finally
    ;
  end;
end;

procedure TfrmMain.MSG_Visible(Sender: TObject);
begin
  MSG_Panel.Visible := true;
  PageControl1.Enabled := false;
end;

procedure TfrmMain.MSTest(Sender: TObject);
var
  t: boolean;
begin
  t := TX_Timer.Enabled;
  TX_Timer.Enabled := False;

  setMseq(50);
  if Sender = button57 then setMseq(1);

  DMC := '112233/9977';

  try
    k_seq := StrToInt(KseqEdit.Text)
  except
  end;      //ma


  SetTComp;
  PLC_Proc(nil);

  TX_Timer.Enabled := t;
end;

procedure TfrmMain.MSGCaptionMouseDown(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  ReleaseCapture;
  TPanel(MSG_Panel).Perform(WM_SYSCOMMAND, $F012, 0)
end;

procedure TfrmMain.MSG_Click(Sender: TObject);
begin
  if Sender = MSG_ok then
    MSG_Result := mrOk
  else if Sender = MSG_Yes then
    MSG_Result := mrYes
  else if Sender = MSG_Cancel then
    MSG_Result := mrCancel
  else if Sender = MSG_No then
    MSG_Result := mrNo;

  PageControl1.Enabled := true;
  MSG_Panel.Visible := false;

end;

procedure TfrmMain.btnEtalonNullClick(Sender: TObject);
var
  Sen: integer;
begin
  for Sen := 1 to 12 do
    AirGTablaDblClickCell(nil, Sen, 2);
end;

procedure TfrmMain.AirGModulSetup(Sender: TObject);
begin
  AirgagePanel.Visible := AirGModulVan.checked;
  AirgageModulGroup.Visible := AirGModulVan.checked;
  AirgGroup.Visible := AirGModulVan.checked;
  if AirGModulVan.Checked then
  begin
    if fileexists(eleresi_ut + 'AirGageTabla.dat') then
    begin
      AirGTabla.Clear;
      AirGTabla.LoadFromFile(eleresi_ut + 'AirGageTabla.dat');
      AirGTabla.RowCount := 17;
      AirGTabla.ColCount := 7;
      AirgTabla_mzOff(nil);
    end;
    openAirgage(Sender);
  end;

  AirGTabla.RowHeights[13] := 1; //.HideRow(13);
  AirGTabla.RowHeights[16] := 1; //HideRow(16);

  if init then
    exit;

  VTM_File.Writebool('Valtozok', 'AirgageModulVan', AirGModulVan.checked);
  SetupStatusPanel;    //Metrix
end;

procedure TfrmMain.btn_AirgageCMD(Sender: TObject);
var
  cmd, cm: ansistring;
  c: word;
  sen: integer;
begin
  tx_timer.Enabled := false;
  AirgageComm.DisableControls;
  sleep(100);
  AirgageComm.ReadBuf(szemet, 990);

  cmd := '';
  try
    btnAirgOffsetNull.Enabled := (Sender = btn_ValveOFF) and (abs(AirgSAvg[4]) < 0.1);  //bejövő


    if Sender = btn_ValveON then
      cmd := 'pV1*'
    else if Sender = btn_ValveOFF then
      cmd := 'pV0*';

 //if sender=TankSet then begin cmd:='pS';c:=strtoint(TankSet.text);lblNincsMentve.Visible:=true;end
    if cmd <> '' then
    begin
      AirgageComm.WriteBuf(cmd[1], 4);
      sleep(200);
    end;
  except
  end;

  AirgageComm.ReadBuf(szemet, 990);
  btnEtalonNull.Enabled := Sender = btn_ValveON;
  btnAirgOffsetNull.Enabled := Sender = btn_ValveOFF;

  AirgageComm.EnableControls;
  tx_timer.Enabled := true;
end;

procedure TfrmMain.AirGageTablaMentes(Sender: TObject);
begin
  AirGTabla.SaveToFile(eleresi_ut + 'AirgageTabla.dat');

end;

procedure TfrmMain.AirGTablaCanEditCell(Sender: TObject; ARow, ACol: Integer; var CanEdit: Boolean);
begin
  CanEdit := cbAirgage.Checked and (ARow > 0); // and (ACol<6);  //fej léc és offset
end;

procedure TfrmMain.AirGTablaDblClickCell(Sender: TObject; ARow, ACol: Integer);
var
  m: Real;
begin
  if ARow < 1 then
    exit;

  if (ACol = 2) or (ACol = 5) then   // Znull
  begin
    try
      Airg_z[ARow] := strToFloatP(AirGTabla.Cells[3, ARow]) + strToFloatP(AirGTabla.Cells[5, ARow]);
    except
      ;
      Airg_z[ARow] := 0;
    end;
    AirGTabla.Cells[5, ARow] := format('%8.2f', [Airg_z[ARow]]);
  end;
end;

procedure TfrmMain.AirGTablaGetCellColor(Sender: TObject; ARow, ACol: Integer; AState: TGridDrawState; ABrush: TBrush; AFont: TFont);
begin
  if Nagyito1.Checked and (AktTabla = 4) and (ACol = sc) and (ARow = sr) then
    Nagyito_ablak.Label1.Color := ABrush.color;

  if (ACol = 2) then
  begin
    if (ARow = 14) then
      if (abs(AirgDISPL[14] - 6000) < 1) then
        ABrush.Color := Zold
      else
        ABrush.Color := Piros;
    if (ARow = 15) then
      if (abs(AirgDISPL[15] - 2000) < 10) then
        ABrush.Color := Zold
      else
        ABrush.Color := Piros;
  end;

end;

procedure TfrmMain.AirGTablaSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  sc := ACol;
  sr := ARow;
  AktTabla := 4;

end;

procedure TfrmMain.cbAirgageClick(Sender: TObject);
begin
  with AirGTabla do
  begin
    if cbAirgage.Checked then
    begin
      FixedCols := 0;
      FixedRows := 0;
    end
    else
    begin
      FixedCols := 1;
      FixedRows := 1;
      AirGageTablaMentes(nil);
      AirgTabla_mzOff(nil);
    end;
  end;
end;

procedure TfrmMain.cbAirgOffsetNullClick(Sender: TObject);
begin
  AirgOffsetEnabled := false;
  if MSG_DLG('M0180', M0180, mtConfirmation) <> mrYes then
    exit;   //# 'Biztosan nullázod a nyomás szenzorokat?'

  AirgOffsetEnabled := true;
end;

procedure TfrmMain.cbElhuzasClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'SzenzorElhuzasFelugyelet', cbElhuzas.checked);
end;

procedure TfrmMain.cbEmCountingClick(Sender: TObject);
begin
  if not init2 then
    begin
      VTM_File.Writebool('Valtozok', 'EmSzamlalasVan', cbEmCounting.checked);
      VTM_File.WriteString('Valtozok', 'EmSzamlalas', edtEmCount.text);
    end;
  if cbEmCounting.checked then edtEmCount.Enabled := true
  else edtEmCount.Enabled := false;

end;

procedure TfrmMain.edtSensorPullLimitExit(Sender: TObject);
begin

  try
    SensorPLimit := StrToInt(edtSensorPullLimit.Text);
  except
    SensorPLimit := 200;
    edtSensorPullLimit.Text := '200';
  end;

  if init then
    exit;
  VTM_File.WriteString('Valtozok', 'SensorPullLimit', edtSensorPullLimit.Text);
end;

procedure TfrmMain.cbTempDelayClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'TempDelayON', cbTempDelay.checked);
end;

procedure TfrmMain.cbTempSensorAvailableClick(Sender: TObject);
var
  status : boolean;
begin
  status := cbTempSensorAvailable.Checked;

  TempMeterGroup.Visible := status;
  if not status then btnCloseTMP.Click;

  if init then
    exit;

  VTM_File.Writebool('Valtozok', 'BeepitettHomeroVan', cbTempSensorAvailable.checked);

end;

procedure TfrmMain.edtTempDelayExit(Sender: TObject);
var
  i: integer;
begin
  try
    i := StrToInt(TempDelay.Text);
  except
    TempDelay.Text := '10';
  end;
  if init then
    exit;
  VTM_File.WriteString('Valtozok', 'TempDelaySec', TempDelay.Text);
end;

procedure TfrmMain.cbEtalonDiagramClick(Sender: TObject);
begin
  btnEtalonDig.Visible := cbEtalonDiagram.Checked;

  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'EtalonDiagram', cbEtalonDiagram.Checked);
end;

//PM-25-0002
procedure TfrmMain.cbExtMeasUsedClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'kulsoMeroEgysegVan', cbExtMeasUsed.checked);
  edtExtMeasSenNr.Enabled := cbExtMeasUsed.Checked;
end;

procedure TfrmMain.cbKitolasClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'SzenzorKitolasFelugyelet', cbKitolas.checked);
end;

procedure TfrmMain.cbKodtrimClick(Sender: TObject);
var
  x: integer;
begin
  if init then
    cbKodtrim.Checked := VTM_File.Readbool('Valtozok', 'KodTrim', false);

  Label70.Visible := cbKodtrim.checked;
  Label72.Visible := cbKodtrim.checked;
  edtKodStart.Visible := cbKodtrim.checked;
  edtKodHossz.Visible := cbKodtrim.checked;
  edtTestKod.Visible := cbKodtrim.checked;

  edtKodStart.Text := VTM_File.ReadString('Valtozok', 'KodStart', '0');
  edtKodHossz.Text := VTM_File.ReadString('Valtozok', 'KodHossz', '60');
  edtTestKod.Text := VTM_File.ReadString('Valtozok', 'KodMinta', 'kódminta, szelekt aktív kód!');

  if init then
    exit;

  VTM_File.Writebool('Valtozok', 'KodTrim', cbKodtrim.checked);

end;

procedure TfrmMain.cbFelfekvesClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'DarabFelfekvesEllenorzes', cbFelfekves.checked);
end;

procedure TfrmMain.cbFormulaClick(Sender: TObject);
begin
  FTForm.Dec4.Checked := Negytizedes.checked;
  FTForm.Visible := cbFormula.Checked;
  //ShowFormula(nil);
end;

procedure TfrmMain.cbMeretClick(Sender: TObject);
begin
  with S_beall do
  begin
    if cbMeret.Checked then
    begin
      FixedCols := 0;
      FixedRows := 0;
    end
    else
    begin
      FixedCols := 1;
      FixedRows := 1;
      MeretTablaMentes(nil);
      MeretTablaPar(nil);
    end;
  end;
end;

////////////////////
procedure TfrmMain.MeretTablaMentes(Sender: TObject);
begin
  S_beall.SaveToFile(eleresi_ut + 'SB_Tabla.dat');
end;

procedure TfrmMain.LVDT;
var
  ST_CMD: array[0..3] of ansiCHAR;
  BCnt: integer;
  adat: longword;
  T1, T2: integer;
  Buffer: string[100];
  sensor, c, p: Integer;
  b: char;
  s: string;
  f, temp, x: real;
  newVal: boolean;
begin
  ST_CMD := '0000';
  c := LVDTcomm.ReadBufUsed;

  if c > 0 then
  try
    LVDTPanel.Caption := 'LVDT' + TikTak;
  except
    ;
  end;    //  Anim[AniCnt+1]

  if (c < 12) or ((c mod 4) <> 0) then
  begin
    ComErr2 := ' C2 rx:' + inttostr(c) + ' tick:' + inttostr(gettickcount - TX_tick) + '  A5:nok ';

    LVDTPanel.Color := clyellow; //Red;
    LVDTComm.Readbuf(Szemet[1], 980);
    LVDTcomm.WriteBuf(ST_CMD[0], 4);      //start
    label75.Caption := 'LVDT error. RX: ' + inttostr(c) + '_byte';
    exit;
  end;

  label75.Caption := 'LVDT open ok:' + inttostr(c) + '_';

  LVDTPanel.Color := Zold;

  FillChar(RX_puff, SizeOf(RX_puff), 0);

  RX_puff.Echo := '9999';       //szinkron karakter kereses

  BCnt := LVDTcomm.ReadBufUsed;

  Label71.Caption := 'LVDT sensor:' + inttostr((BCnt - 4) div 4);

  BCnt := LVDTcomm.ReadBuf(RX_puff.Echo[0], 200);   //első 4 karakter CMO out '0000'

  LVDTComm.Readbuf(Szemet[1], 980);

  LVDTcomm.WriteBuf(ST_CMD[0], 4);      //start

  if not (RX_puff.Echo = '0000') then
    exit;



  if ((HS = 2) or (prbMX.Checked)) and (Mx < Mx_meresszam) then
  begin
    inc(Mx);
    Label3.Caption := 'MX: ' + inttostr(Mx) + '  ';

    for sensor := 1 to LVDT_sen do
    try
      T1 := RX_puff.LVDT[sensor]; //and $ffffffff;
      r_puff[sensor, Mx] := T1;   //LVDT szenzor tárolás
    except
    end;

    r_puff[Temp_Sensor, Mx] := Round(TMPCelsius * 1000);    //TMP hőmérő*10

    //hexacon 24.01.19.
    //Ez is ki volt kommentelve mikor "ki volt véve" a D18 mérés
     if (SHexagon>0) and  D18Merve.Visible then r_puff[SHexagon, Mx] := Round(D18Hexagon);   ///////

    exit;
  end;

 // if PlsLVDT then
    for sensor := 1 to LVDT_sen do
      try
        T1 := RX_puff.LVDT[sensor];
        f := T1 / 100;
        f := LPVal[sensor] + (f - LPVal[sensor]) * 0.3;  //LP filter
        LPVal[sensor] := f;                              //LP
        micron[sensor] := f * m_const[sensor] - z_const[sensor];
      except
      end;


   if (PageControl1.ActivePage = Tabsensor) then
         begin
            for sensor := 1 to LVDT_sen do
              begin
                  LVDTTabla.Cells[1, sensor] := formatFloat('0.0', LPVal[sensor]);
                  LVDTTabla.Cells[2, sensor] := formatFloat('0.0', micron[sensor]);   //temp
              end;

            if ChmCalculator.Checked then
                  lblMsetSD.Caption:=  formatFloat('0.0',Akt_m*(LPVal[SmSensor] -RefSensor));

            try s_to_at(nil); except  end;

            if Temp_Sensor > 0 then
                  LVDTTabla.Cells[2, Temp_Sensor] := formatFloat('0.00', TMPCelsius);
         end;

end;

procedure TfrmMain.Robot;
var
  c, Tcnt: integer;
  p, RITemp, ROTemp: UINT64;
  Rx10: boolean;
  TempROut: Robot_puffer;
begin

  if not cbRobotRun.Checked then
    exit;

  Rx10 := false;

  RobotComm.CTS;       //port ellenőrzés
  if not (Robotcomm.active and (GetLastError = 0)) then
    RobotPanel.Color := Piros
  else
  begin
    c := Robotcomm.ReadBufUsed;
    Rx10 := (c = 10);
    if Rx10 then
    try
      Robotcomm.ReadBuf(RIn.CMD[0], 10);
      RobotPanel.Caption := 'Rob' + TikTak;
    except
      ;
    end
    else
      RobotComm.Readbuf(s[1], 999); //szemet
  end;

///////////////////////////////////


  if not Rx10 then
    RIn.RIO := 0;       //nincs bejövő akkor szimulátor

   // if PLCInp(I_darabUlek) then SetR2(RO_darabUlek)else ResetR2(RO_darabUlek); //R19 mérendő db ülék
//    if PLCInp(I_EtalonUlek) then SetR2(RO_EtalonUlek)else ResetR2(RO_EtalonUlek); //R19 etalon ülék
//    if PLCInp(I_ValminUlek) then SetR2(RO_ValminUlek)else ResetR2(RO_ValminUlek); //R19 Val_min ülék
//    if PLCInp(I_ValmaxUlek) then SetR2(RO_ValmaxUlek)else ResetR2(RO_ValmaxUlek); //R19 Val_max ülék

   //Prepae & write output---------
  ROTemp := ROut.RIO;
  if form5.Robot_Direct_Input.checked then
    RIn.RIO := (RIn.RIO or Form5.ROBOTIN_SON) and Form5.ROBOTIN_SOFF;
  if form5.Robot_Direct_out.checked then
    ROTemp := (ROTemp or Form5.ROBOTOUT_SON) and Form5.ROBOTOUT_SOFF;

  if (Form5.Visible) then
  begin
         //Robot input kijelzése
    if not (RInLast = RIn.RIO) then
    try
      RInLast := RIn.RIO;
      c := Form5.Robot_Input_box.Items.Count - 1;
      if c > 64 then
        c := 64;
      p := RInLast;

      for c := 1 to c do
      begin
        Form5.Robot_Input_box.Checked[c] := odd(p);
        p := p shr 1;
      end;
    except
      ;
    end;

         //Robot kimenetek  kijelzése
    if not (ROutLast = ROTemp) then
    try
      ROutLast := ROTemp;
      p := ROTemp;
      c := Form5.Robot_Out_box.Items.Count - 1;
      if c > 64 then
        c := 64;
      for c := 1 to c do
      begin
        Form5.Robot_Out_box.Checked[c] := odd(p);
        p := p shr 1;
      end;
    except
      ;
    end;
  end;



      //write robot IO
  if not (RobotPanel.Color = Piros) then
  begin
    TempROut.CMD := 'RO';
    TempROut.RIO := ROTemp;

    Tcnt := Robotcomm.WriteBuf(TempROut.CMD[0], 10);

    if Rx10 then
      RobotPanel.Color := Zold
    else
      RobotPanel.Color := Sarga;
  end;

end;

procedure TfrmMain.RobotengedelyezveSetup(Sender: TObject);
begin
  RobotPanel.Visible := Robotengedelyezve.Checked;

  GroupBoxRobot.visible := Robotengedelyezve.Checked;

  btnRobotBe.Visible := Robotengedelyezve.Checked;
  btnRobotKi.Visible := Robotengedelyezve.Checked;

  UzemPanel.Visible := Robotengedelyezve.Checked;

 // if (debug=true) then    ShowMessage('Robot: 1');


  if Robotengedelyezve.Checked then
  begin
 //     if debug=true then    ShowMessage('Robot: 2');

    RobotUzemKi(nil);
 //     if debug=true then    ShowMessage('Robot: 3');

    try
      Robotnaplo(Sender);
    except
      ;
    end;
 //     if debug=true then    ShowMessage('Robot: 4');

    OpenRobot(Sender);
//      if debug=true then    ShowMessage('Robot: 5');


  end
  else
    CloseRobot(Sender);

  if init then  exit;


  VTM_File.Writebool('Valtozok', 'RobotEngedelyezve', RobotEngedelyezve.checked);

  SetupStatusPanel;

end;

function TfrmMain.DispHist(var D, T: real; Digit: integer): string;       //D és mm s mm.00
var
  xd, xt: real;
begin
  case Digit of
    0:
      begin
        xt := T * 1;
        xd := D * 1;

        if abs(xt - xd) > 0.75 then
          D := round(xt) / 1;
        Result := formatFloat('0.', D);
      end;
    1:
      begin
        xt := T * 10;
        xd := D * 10;

        if abs(xt - xd) > 0.75 then
          D := round(xt) / 10;
        Result := formatFloat('0.0', D);
      end;
    2:
      begin
        xt := T * 100;
        xd := D * 100;

        if abs(xt - xd) > 0.75 then
          D := round(xt) / 100;
        Result := formatFloat('0.00', D);
      end;
    3:
      begin
        xt := T * 1000;
        xd := D * 1000;

        if abs(xt - xd) > 0.75 then
          D := round(xt) / 1000;
        Result := formatFloat('0.000', D);
      end;

    4:
      begin
        xt := T * 10000;
        xd := D * 10000;
        if abs(xt - xd) > 0.75 then
          D := round(xt) / 10000;
        Result := formatFloat('0.0000', D);
      end;
    5:
      begin
        xt := T * 100000;
        xd := D * 100000;
        if abs(xt - xd) > 0.75 then
          D := round(xt) / 100000;
        Result := formatFloat('0.00000', D);
      end;
    6:
      begin
        xt := T * 1000000;
        xd := D * 1000000;
        if abs(xt - xd) > 0.75 then
          D := round(xt) / 1000000;
        Result := formatFloat('0.000000', D);
      end;

  end;

end;



procedure TfrmMain.DMCKellClick(Sender: TObject);
begin
  if init then
    exit;

  VTM_File.Writebool('Valtozok', 'DMCKell', DMCKell.checked);

end;

procedure TfrmMain.Button50Click(Sender: TObject);
var
  x: boolean;
  i: integer;
begin
  formCloseQuery(Sender, x);

  dialog_br := VTM_File.ReadString('Valtozok', 'Br_szam_' + HNSOperacio.Text, '0');
  dialog_db := VTM_File.Readstring('Valtozok', 'dialog_db' + HNSOperacio.Text, '0');
//label10.Caption:='  '+misc('M0181',M0181);//+dialog_db;         //#  ' db: '


  try
    TempS := 'Tendencia_' + HNSOperacio.Text + '.dat';
    i := FileOpen(TempS, fmOpenRead or fmShareDenyNone);
    fileread(i, tend[1, 1], sizeof(tend));
  except
  end;
  Fileclose(i);
  etabla.Refresh;
end;

procedure TfrmMain.Button60Click(Sender: TObject);
begin
  inc(Mx);

end;

procedure TfrmMain.btnStepClick(Sender: TObject);
begin
  SStep := true;
end;



//////////////validálás

procedure TfrmMain.ErdessegC1(Sender: TObject);
begin
  ErdessegClear1(-1);     //erd1 mérés következik
end;

procedure TfrmMain.ErdessegC2(Sender: TObject);
begin
  ErdessegClear2(-1);    //erd2 mérés következik
end;

procedure TfrmMain.ErdessegC3(Sender: TObject);
begin
  ErdessegClear3(-1);    //erd3 mérés következik
end;

procedure TfrmMain.ErdessegClear1(Cnt: integer);
begin
  ErdessegdbCnt1 := Cnt;
  btnClErdesseg1.Caption := inttostr(Cnt);
end;

procedure TfrmMain.ErdessegClear2(Cnt: integer);
begin
  ErdessegdbCnt2 := Cnt;
  btnClErdesseg2.Caption := inttostr(Cnt);
end;

procedure TfrmMain.ErdessegClear3(Cnt: integer);
begin
  ErdessegdbCnt3 := Cnt;
  btnClErdesseg3.Caption := inttostr(Cnt);
end;

function TfrmMain.isRMeasNeeded(): boolean;
var
  db: integer;
begin
  ErdessegKell := false;
  btnclErdesseg1.Caption := inttostr(ErdessegdbCnt1);
  btnclErdesseg2.Caption := inttostr(ErdessegdbCnt2);
  btnclErdesseg3.Caption := inttostr(ErdessegdbCnt3);

  if SJ220VanBox.Checked and (k_seq = 0) then
    case AktCNC of
      1:
        begin
          try
            db := strtoint(ErdessegGyak1.text);
          except
            ;
            ErdessegGyak1.Text := '10';
            db := 10;
          end;
          ErdessegKell := ((ErdessegdbCnt1 + 1) >= db) or (ErdessegdbCnt1 < 0);
        end;
      2:
        begin
          try
            db := strtoint(ErdessegGyak2.text);
          except
            ;
            ErdessegGyak2.Text := '10';
            db := 10;
          end;
          ErdessegKell := ((ErdessegdbCnt2 + 1) >= db) or (ErdessegdbCnt2 < 0);
        end;
      3:
        begin
          try
            db := strtoint(ErdessegGyak3.text);
          except
            ;
            ErdessegGyak3.Text := '10';
            db := 10;
          end;
          ErdessegKell := ((ErdessegdbCnt3 + 1) >= db) or (ErdessegdbCnt3 < 0);
        end;
    end;

  Result := ErdessegKell;
end;


///////////////////////////////////////////////////////////////////////

procedure TfrmMain.KalibNaplo(es: string);
var
  s: ansistring;
  dt: string;
  fh, i: integer;
  et: real;
begin
  try
    dt := ExtractFilePath(application.ExeName) + 'CalLog.txt';        // #

    if fileexists(dt) then
      fh := fileopen(dt, fmopenWrite or fmShareDenyNone)
    else
    begin
      fh := filecreate(dt);
      s := #9 + #9; //dátum + esemény
      for i := 1 to et_sor do      //etabla.RowCount
        if etabla.RowHeights[i] > 0 then
          s := s + etabla.Cells[0, i] + #9;   //fejléc
      s := s + #13 + #10;
      filewrite(fh, s[1], length(s));
    end;

    s := #9 + #9; //dátum + esemény

    for i := 1 to etabla.RowCount - 1 do
    begin
      if etabla.RowHeights[i] > 0 then      //ha aktív a sor
      begin
        try
          et := strToFloatP(etabla.cells[6, i]);  // ha van etalon érték
          s := s + etabla.Cells[16, i];            //eltérés
        except
        end;
        s := s + #9;                             //tab
      end;
    end;

    s := LogNow + s + es + #9 + #13 + #10;
    fileseek(fh, 0, 2);
    filewrite(fh, s[1], length(s));  //append

  except
    MSG_DLG('M0183', M0183, mtError);  //#  'Hiba a kalibrációs napló mentésekor!!!'
  end;

  try
    fileclose(fh);
  except
  end;

end;

procedure TfrmMain.btnExitClick(Sender: TObject);
begin
  close;
  Application.Terminate;
end;

procedure TfrmMain.btnFFBEClick(Sender: TObject);
begin
  FFKikapcsolva := false;

end;

procedure TfrmMain.btnFFKIClick(Sender: TObject);
begin
  FFKikapcsolva := true;
end;

procedure TfrmMain.btnHosszElhuzasBEClick(Sender: TObject);
begin
  HosszElhuzas_BE();
end;

procedure TfrmMain.btnHosszElhuzasKiClick(Sender: TObject);
begin
  HosszElhuzas_KI();
end;

procedure TfrmMain.btnInsertRowClick(Sender: TObject);
begin
  if Sender = btnInsertRow then
    etabla.InsertRows(Aktrow, 1);
  if Sender = btnDeleteRow then
    etabla.RemoveRows(Aktrow, 1);

end;

procedure TfrmMain.btnLetolasBEClick(Sender: TObject);
begin
  Letolas_BE();
end;

procedure TfrmMain.btnLetolasKIClick(Sender: TObject);
begin
  Letolas_KI();
end;

procedure TfrmMain.btnLevegoBEClick(Sender: TObject);
begin
  Levego_BE();
end;

procedure TfrmMain.btnLevegoKIClick(Sender: TObject);
begin
  Levego_KI();
end;

procedure TfrmMain.btnLicenceClick(Sender: TObject);
begin
  chkLicence;
end;

function TfrmMain.chkLicence:integer;
var
 FileDateTime,D,DEnd: TDateTime;
 a,b,c,dt,Licence,Code,StrNow:string;
 cnt,DemoDate,TempD,NowInt,RND:integer;
begin

  exit;

  if PrgLicence>=2 then exit;


  RND:=Random(100000);
  dateTimeToString(StrNow,'yyyymmdd',Trunc(now));
  NowInt:=StrToInt(StrNow);

  archiver := TZipForge.Create(nil);
  try
    with archiver do
    begin
      Password  :='Jadranka2';
      Filename := 'LDat.dat';  // Set the name of the archive file we want to create
      if FileExists(Filename) then OpenArchive(fmOpenReadWrite)           // set Mode to fmCreate  fmreadwrite??
                              else
                              begin
                                OpenArchive(fmCreate);
                                AddFromString('D2','20240925');  //end of licence
                                AddFromString('L3','Time limited ');//inttostr(20250102 xor (9182736455)));
                                AddFromString('Cnt','1');
                              end;

      ExtractToString('L3',Licence);
      ExtractToString('D2',a);

      try
        b:='20010101' ;
        DemoDate:=0;
        ExtractToString('D2',b);
        DemoDate:=StrToInt('0'+b);
      except end;


      if (Licence='OK') then
         begin
            PrgLicence:=2;
         end
         else begin
            if (NowInt <= Demodate) then PrgLicence:=1;  //DEMO

            while PrgLicence<1 do
               begin
                  try
                    b:='20010101' ;
                    DemoDate:=0;
                    ExtractToString('D2',b);
                    DemoDate:=StrToInt('0'+b);
                   except end;


                  if (edtPW.Text =EBNr) then
                          begin
                            edtPW.Text:='';
                            dateTimeToString(a,'yyyymmdd',Trunc(now)+random(30)+90);   //+3 hónap  rnd(30)nap
                            AddFromString('D2',a);
                            CloseArchive();
                            exit;
                          end;



                        if (edtPW.Text='540630')  //
                         then
                            begin
                              edtPW.Text:='';
                              AddFromString('L3','OK');
                              CloseArchive();
                              exit;
                            end;


                    CloseArchive();
                    MessageDlg('Exception Error: #000000',mtError,[mbOK],0);
                    edtPW.Text:='';
                    Halt;
                    //Application.Terminate;

                    //exit;

                 end;
         end;

         CloseArchive();
    end;
  except
    on e: Exception do
    begin
      Writeln('Exception: ', e.Message);
      Readln;       // Wait for the key to be pressed
    end;
  end;
  Result:= PrgLicence;

end;

procedure TfrmMain.btnStockCleanOnClick(Sender: TObject);
begin
  Tisztitas_BE();
end;

procedure TfrmMain.btnStockCleanOFFClick(Sender: TObject);
begin
  Tisztitas_KI();
end;

procedure TfrmMain.Button19Click(Sender: TObject);
begin
  SJ220Return();
end;

procedure TfrmMain.Button23Click(Sender: TObject);
begin
  //SetR2(RO_Jodb);

end;

procedure TfrmMain.Button25Click(Sender: TObject);
begin
  minosit;
  etabla.Refresh;
  kalibnaplo('Test');
end;

procedure TfrmMain.cbEditSenName(Sender: TObject);
var
  i: integer;
begin
  if checkBox5.Checked then
  begin
    LVDTTabla.FixedRows := 0;
    LVDTTabla.FixedCols := 0;
    etabla.FixedRows := 0;
    etabla.FixedCols := 0;
    for i := 1 to LVDTTabla.RowCount - 1 do
      LVDTTabla.RowHeights[i] := 18;

  end
  else
  begin
    LVDTTabla.FixedRows := 1;
    LVDTTabla.FixedCols := 1;
    etabla.FixedRows := 1;
    etabla.FixedCols := 1;

    for i := 1 to LVDTTabla.RowCount - 1 do
      if LeftStr(LVDTTabla.Cells[0, i], 1) = '!' then
        LVDTTabla.RowHeights[i] := 0;

  end;

end;

procedure TfrmMain.s_be(Sender: TObject);
begin
  try
    Opendialog3.InitialDir := eleresi_ut;
    if not (Opendialog3.Execute) then
      exit;
    if fileexists(Opendialog3.FileName) then
      LVDTTabla.LoadFromFile(Opendialog3.FileName)
    else
      MSG_DLG('M0184', M0184, mtError);       //#  'Hiba az kalibrációs adatok betöltésében!!!'
    LVDTTabla.RowCount := SensorTablaRowCnt; //LVDT_sen+1;

    cbEditSenName(Sender); // show hide sensors

    if Temp_Sensor > 0 then
    begin
      LVDTTabla.cells[0, Temp_Sensor] := 'Part temp.[C°]';
      LVDTTabla.cells[0, Temp_Sensor + 1] := 'Sen. temp.[C°]';

    end;

  finally
  end;
end;

procedure TfrmMain.S_beallSelectCell(Sender: TObject; ACol, ARow: Integer; var CanSelect: Boolean);
begin
  sc := ACol;
  sr := ARow;
  AktTabla := 2;
end;

procedure TfrmMain.CheckBox3Click(Sender: TObject);
begin
  clrd(Sender);
  diagram(Sender);
end;

function TfrmMain.Lftofile(s: string): string;
var
  i: Integer;
begin
  if Pos(#13, s) > 0 then
    for i := 1 to Length(s) do
    begin
      if s[i] = #13 then
        s[i] := #9;
      if s[i] = #10 then
        s[i] := #8;
      if s[i] = #0 then
        s[i] := #1;

    end;
  result := s;
end;

function TfrmMain.KodTeszt(s: ansistring): boolean;
var
  x, sx: integer;
begin
  Result := false;
  if (KodkezelesVan.Visible and KodkezelesVan.Checked) then      //23.07.05. KodkezelesVan
  begin
    try
      x := strtoInt(KodHossz.Text);
    except
      ;
      x := 10;
      KodHossz.Text := '10';
    end;
    sx := length(s);
    if (x > 0) and (x <> sx) then
      exit;    //Hibás kódhossz

    x := length(KodVeg.Text);
    if (x > 0) and not (RightStr(s, x) = KodVeg.Text) then
      exit; //hibás kódvég
  end;
  Result := true;
end;

function TfrmMain.MetrixAut_kal(Sender: TObject): boolean;
begin
  result := FTForm.Kalibral;
end;

procedure TfrmMain.AutoRestartClick(Sender: TObject);
begin
  if init then
    exit;
  VTM_File.Writebool('Valtozok', 'AutRestart', AutoRestart.checked);
end;

procedure TfrmMain.Button4Click(Sender: TObject);
begin
  DCMIn.KodMask := KodMask.Text;
  try
    DCMForm.ShowModal;
  except
    ;
  end;
end;

procedure TfrmMain.Robotnaplo(Sender: TObject);
var
  fh: integer;
  s: ansistring;
begin
  try
    if fileexists('RobotLog.txt') then
      fh := fileopen('RobotLog.txt', fmopenWrite or fmShareDenyNone)
    else
      fh := filecreate('RObotLog.txt');

    fileseek(fh, 0, 2);  //append
    s := LogNow;                          //FormatDateTime('yyyy.mm.dd hh:mm:ss  ',now);

    if Sender = frmMain then
      s := #13 + #10 + s + 'prg start' // #
    else
      s := s + '  st:' + ComStatus;
    s := s + '  ' + ComErr1 + '  ' + ComErr2 + '  ' + m_s.caption + #13 + #10;
    filewrite(fh, s[1], length(s));
  finally
    fileclose(fh);
  end;
  ComErr1 := '';
  ComErr2 := '';
end;

procedure TfrmMain.xxST(Sender: TObject);
begin
  Shifttend;
end;

procedure TfrmMain.Edit_Enter(Sender: TObject);
var
  x, y: integer;
begin
  edt.Caption := '';

  if Sender = edtUser then
  begin
    edt.Caption := misc('M0132', M0132); // 'Felhasználó';     //#
    edtUser.SelectAll;
    edtUser.Font.Color := clYellow;
    TempUser := '';
    edtUser.Text := '';
  end;
  if Sender = edtPW then
  begin
    edt.Caption := misc('M0133', M0133); // 'Jelszó';          //#
    edtPW.SelectAll;
    edtPW.Font.Color := clYellow;
    TempPW := '';
    edtPW.Text := '';
    edtPW.PasswordChar := '*';
  end;

  //  exit;
  with (Sender as Tedit) do
  begin
    if Sender = edtBr then
    begin
      edt.Caption := 'Br';
      x := Left + width + PanelP2.left;
      x := PageControl1.Left + PageControl1.Width - Kbd_Panel.Width;
      y := PageControl1.top + PageControl1.Height - Kbd_Panel.Height;
      text := '';
      edtNum.PasswordChar := #$0;
    end
    else if Sender = edtSNr then
    begin
      edt.Caption := 'Darab sorszám';
      x := Left + width + PanelP2.left;
      x := PageControl1.Left + PageControl1.Width - Kbd_Panel.Width;
      y := PageControl1.top + PageControl1.Height - Kbd_Panel.Height;
      Text := '';
      edtNum.PasswordChar := #$0;
    end
    else
    begin
      edtNum.PasswordChar := PasswordChar;
      x := Left + width + PanelP2.left;
      x := PageControl1.Left + PageControl1.Width - Kbd_Panel.Width;
      y := PageControl1.top + PageControl1.Height - Kbd_Panel.Height;
      text := '';
      font.Color := clWhite;
    end;

  end;

  if not TouchEn.Checked then
    exit;
 //   edt.Caption:='';
  Kbd_Panel.Left := x-10;
  Kbd_Panel.Visible := true;
  Kbd_Panel.Top := y-10; //71;  //17.04.05
end;

procedure TfrmMain.Edit_UserExit(Sender: TObject);
begin
  if (TempUser = '') then
    TempUser := edtUser.Text;

  if cbAutLNG.Checked then
    if SetUserLang(btnBelep) then
      PrgVerzio.Caption := misc('M0043', M0043) + Pver;

  edtUser.font.Color := $0070543C;
  Kbd_Panel.Visible := False;
  edtnum.Text := '';
end;

procedure TfrmMain.Edit_PWExit(Sender: TObject);
begin
  if (TempPW = '') then
    TempPW := edtPW.Text;
  edtPW.font.Color := $0070543C;
  Kbd_Panel.Visible := False;
  edtnum.Text := '';
end;

procedure TfrmMain.Edit_KeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin

  if (Key = VK_Return) and (Sender = edtUser) then       //   or (key=VK_tab)
  begin
    Key := 0;
    edtPW.SetFocus;
    exit;
  end;
  if (Sender = edtPW) and (Key = VK_Return) then
  begin
    Key := 0;
    TempPW := edtPW.Text;
    Kbd_Panel.Visible := False;
    OkClick(nil);
    exit;
  end;

  if (Sender = btnBelep) and ((Key = VK_Return) or (Key = VK_SPACE)) then
  begin
    Kbd_Panel.Visible := False;
    OkClick(nil);
    exit;
  end;

  if (Key = 46) then       //delete       (key=106)or (key=67)or
  begin
    Key := 8;
    (Sender as Tedit).Text := '';  //Clear
  end;

  edtNum.Text := (Sender as Tedit).Text;
end;

//procedure TfrmMain.edtBrChange(Sender: TObject);
//begin
//  VTM_File.WriteString(RszKey, 'BrAktual', EdtBr.text);
//
//end;

//PM-25-0002
procedure TfrmMain.edtExtMeasSenNrChange(Sender: TObject);
var
  newValue: integer;
begin
  try
    newValue := StrToInt(edtExtMeasSenNr.text);
    if (newValue >= 0) and (newValue <= 100) then
      begin
        VTM_File.WriteString('Valtozok', 'KulsoEgssegTapintoja', edtExtMeasSenNr.text);
        SHexagon := newValue;
      end
    else
      begin
        ShowMessage('Rossz érték! Követelmény: 0 <= érték <=100');
        edtExtMeasSenNr.text := VTM_File.ReadString('Valtozok', 'KulsoEgssegTapintoja', '0');
      end;
  except
    on E: EConvertError do
      ShowMessage('A megadott érték nem értelmezhető számként: ' + edtExtMeasSenNr.text);
  end;
end;


procedure TfrmMain.edtKodStartExit(Sender: TObject);
var
  x: integer;
begin
  try
    x := StrToInt(edtKodStart.Text);
  except
    ;
    x := 1;
  end;
  VTM_File.Writeinteger('Valtozok', 'KodStart', x);

  try
    x := StrToInt(edtKodHossz.Text);
  except
    ;
    x := 1;
  end;
  VTM_File.Writeinteger('Valtozok', 'KodHossz', x);
  VTM_File.WriteString('Valtozok', 'KodMinta', edtTestKod.Text);

end;

procedure TfrmMain.edtManCodeEnter(Sender: TObject);
begin
  edtManCode.Text := '';
  KeziDMC := '';

  edtManCode.Color := clYellow;
end;

procedure TfrmMain.edtManCodeExit(Sender: TObject);
begin
  edtManCode.Color := clInfoBk;
  KeziDMC := edtManCode.text;
end;

procedure TfrmMain.edtManCodeKeyUp(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if (Key = VK_RETURN) then
  begin
    //ShowMessage('VK_return');
    edtManCodeExit(nil);
  end;
end;

procedure TfrmMain.edtPWEnter(Sender: TObject);
begin
  if edtPW.Font.Color <> clWhite then
  begin
    edtPW.PasswordChar := '*';
    edtPW.text := '';
     //TempPW:='';
    edtPW.Font.Color := clWhite;
  end;
end;

procedure TfrmMain.edtTestKodMouseUp(Sender: TObject; Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
begin
  edtKodStart.Text := IntToStr(edtTestKod.SelStart);
  edtKodHossz.Text := IntToStr(edtTestKod.SelLength);
  edtKodStartExit(nil);
end;

procedure TfrmMain.Kbd_down(Sender: TObject; var Key: Word; Shift: TShiftState);
begin
  if Key = 13 then
  begin
    Key := VK_TAB;
    Kbd_Panel.Visible := false;
    Kbd_Panel.Refresh;
  end;
end;

/// teszt rutinok ///

//set m
procedure TfrmMain.edtHezagoloChange(Sender: TObject);
 begin
 try
    Hezagolo:= strToFloat(StringReplace(edtHezagolo.Text,'.',',',[rfReplaceAll]));
 except;
    hezagolo:=50.0;
 end;
    btnrefplus.caption:=formatFloat('0.0', hezagolo) +' um';
end;


procedure TfrmMain.btnSetRefClick(Sender: TObject);
begin

 if Sender=btnRef     then  RefSensor:= LPVal[SmSensor];
 if Sender=btnRefPlus then  RefP50Sensor:= LPVal[SmSensor];

 try
   Akt_m:= - Hezagolo/(RefP50Sensor-RefSensor);
   lblMset_m.Caption:=  formatFloat('0.0000',Akt_m );
   lblMsetSD.Caption:=  formatFloat('0.0',Akt_m*(RefP50Sensor-RefSensor));
 except  end;
end;

procedure TfrmMain.btnSet_mClick(Sender: TObject);
begin
  LVDTTabla.Cells[4,SmSensor] :=lblMset_m.Caption; //'m';
  m_const[SmSensor]:=Akt_m;
end;

procedure TfrmMain.btnSJ220StartClick(Sender: TObject);
begin
  StartSJ220();
end;

procedure TfrmMain.ChmCalculatorClick(Sender: TObject);
begin
m_calculator.Visible:=ChmCalculator.Checked;
end;
///////////////////////////////






procedure TfrmMain.btnRCalibStartClick(Sender: TObject);
begin
//  if stopRequest then exit;
//  if startRequest then exit;

  rCalibRequest:=true;
  SetUzenet('Érdességmérő kalibrálás', clBlack);

end;

procedure TfrmMain.btnRefMSSClick(Sender: TObject);
begin
  RefressMSS(true);
end;

procedure TfrmMain.btnRemLogOutTimeClick(Sender: TObject); //PM-25-0021
begin
  lbLogOutTimes.Items.Delete(lbLogOutTimes.ItemIndex);
  SaveLogoutTimes();
end;

procedure TfrmMain.btnReSetAllClick(Sender: TObject);
begin
  resetAllOutpts();
end;

procedure TfrmMain.btnRndMClick(Sender: TObject);
begin
  Button9.Click;
end;

procedure TfrmMain.RefDLGClick(Sender: TObject);
begin
  MSG_DLG('M0137', M0137, mtWarning);     //#    'Töltsd ki a dolgozó kódot!'
  MSG_DLG('M0137', M0137, mtError);     //#    'Töltsd ki a dolgozó kódot!'

end;

procedure TfrmMain.RefressMSS(User: boolean);
begin
  lblUzenet.caption := StringReplace(Format(misc(Last2Mess, Last2def), [Last2Args[0], Last2Args[1]]), '\n', #13#10, [rfReplaceAll]);
  pnl_Meas_MsgPanel.Height := lblUzenet.Height;
end;

procedure TfrmMain.xxxx(Sender: TObject);
var
  i, z: integer;
  Korr0, Korr1, x: real;
begin

  if Sender = Button25 then //SetUzenet(MSS('M0067',M0067),piros);
    SetUzenet(' A levegős érzékelő hibás munkadarab felfevést érzékel!' + #13#10 + ' A mérés csak jó munkadarab felfekvéssel indítható!', clRed);

  if Sender = Button31 then
    SetUzenet(MSS('M0101', M0101, ['123456', '7890', '9999']), sarga);

                         //SetUzenet(MSS('M0109',M0109,[ValMaxID.text]),clRed);   //
  SetTComp;

  if Sender = btnRndM then     //RND mérés
  begin
    mereseRandom(Sender);
    KalNull.Enabled := true;
    btnAutKalib.Enabled := true;
  end;

  if Sender = btnRecalc then     //újra számol
  begin
    FTForm.MeresTest(nil); //
  end;

  if Sender = btnAutKalib then     //aut kalib
  begin
    etabla.ColWidths[11] := 80;
    etabla.ColWidths[12] := 80;
    if kteszt_AF(1) then
    begin
      SetUzenet(#13 + MSS('M0100', M0100), Zold);
      for i := 1 to etabla.Rowcount - 1 do
        if etabla.RowHeights[i] > 0 then
          FTForm.AutKalibralas(nil);
    end
    else
      SetUzenet(MSS('M0106', M0106), Piros);
    etabla.Refresh;
  end;

  if Sender = KalNull then
  begin
    FTForm.KalibralasNull(nil);
       //23.02.08 s_mentes(sender);
    e_mentes(Sender);
    Kalibralva;
  end;
end;

procedure TfrmMain.Set_EtalonTemp(Sender: TObject);
begin
  edtetalonc.Text := FormatFloat('0.00', TMPCMeter);
end;

procedure TfrmMain.Set_PartTemp(Sender: TObject);
begin
  edtDarabC.Text := FormatFloat('0.00', TMPCMeter);
end;

procedure TfrmMain.Button27Click(Sender: TObject);
var
  s: TStringList;
begin
  s := TStringList.Create;
  VTM_File.ReadSection('PLC IO', s);
  Memo2.Lines.AddStrings(s);
  Memo2.Lines.Append('----');
  s.Clear;
  VTM_File.ReadSectionValues('PLC IO', s);
  Memo2.Lines.AddStrings(s);

  s.Free;
end;

procedure TfrmMain.Button65Click(Sender: TObject);
var
  l: integer;
begin
  repeat
    KeziDMC := InputBox('A DMC nem olvasható.', 'Írd be a DMC-t!', '');
    l := Length(KeziDMC);
    ShowMessage(KeziDMC + ' length:' + IntToStr(l));
  until (l > 3);
end;

procedure TfrmMain.Button66Click(Sender: TObject);
begin
  Kalibralva;
  k_seq := 0;
end;

procedure TfrmMain.setPlcVariables();
begin
  setMetrixInVarNames();
  setMetrixOutVarNames();
  setPlcInPortCount(24);
  setPlcOutPortCount(24);
//  setRobotInPortCount(24);
//  setRobotOutPortCount(24);

end;


///// ---------- Getters and setters-------------------------------------
procedure TfrmMain.setMetrixInVarNames();
begin
  //PLC       //PM-25-0030
  metrixAddVarName(metrixInVarNames,'I_darabKINT');
  metrixAddVarName(metrixInVarNames,'I_darabBENT');
  metrixAddVarName(metrixInVarNames,'I_CsucsNYITVA');
  metrixAddVarName(metrixInVarNames,'I_CsucsZARVA');
  metrixAddVarName(metrixInVarNames,'I_MotorPOZ');
  metrixAddVarName(metrixInVarNames,'I_darabUlek');
  metrixAddVarName(metrixInVarNames,'I_EmOK');
  metrixAddVarName(metrixInVarNames,'I_StartG1');
  metrixAddVarName(metrixInVarNames,'I_StartCodeRead');
  metrixAddVarName(metrixInVarNames,'I_StopG');

  //Robot  //PM-25-0030
  metrixAddVarName(metrixInVarNames,'RI_READY');
  metrixAddVarName(metrixInVarNames,'RI_BUSY');
  metrixAddVarName(metrixInVarNames,'RI_WpPresent');
  metrixAddVarName(metrixInVarNames,'RI_CalNEEDED');
  metrixAddVarName(metrixInVarNames,'RI_DmcNOK');
  metrixAddVarName(metrixInVarNames,'RI_WpOK');
  metrixAddVarName(metrixInVarNames,'RI_WpNOK');
  metrixAddVarName(metrixInVarNames,'RI_CalOK');
  metrixAddVarName(metrixInVarNames,'RI_CalNOK');

end;

procedure TfrmMain.setMetrixOutVarNames();
begin
  //PLC       //PM-25-0030
  metrixAddVarName(metrixOutVarNames,'O_FF');
  metrixAddVarName(metrixOutVarNames,'O_LevegoBE');
  metrixAddVarName(metrixOutVarNames,'O_CsucsZAR');
  metrixAddVarName(metrixOutVarNames,'O_CsucsNYIT');
  metrixAddVarName(metrixOutVarNames,'O_MdarabBE');
  metrixAddVarName(metrixOutVarNames,'O_MdarabKI');
  metrixAddVarName(metrixOutVarNames,'O_Vilagitas');
  metrixAddVarName(metrixOutVarNames,'O_HSzenzorEl');
  metrixAddVarName(metrixOutVarNames,'O_MdarabLE');
  metrixAddVarName(metrixOutVarNames,'O_LefujasBE');
  metrixAddVarName(metrixOutVarNames,'O_LedG1');
  metrixAddVarName(metrixOutVarNames,'O_LedG2');
  metrixAddVarName(metrixOutVarNames,'O_LedSG');
  metrixAddVarName(metrixOutVarNames,'O_MotorStart');

  //Robot            //PM-25-0030
  metrixAddVarName(metrixOutVarNames,'RO_DoorClosed');
  metrixAddVarName(metrixOutVarNames,'RO_StartMeas_1');
  metrixAddVarName(metrixOutVarNames,'RO_StartCodeRead');
  metrixAddVarName(metrixOutVarNames,'RO_StartCalib');

end;

procedure TFrmMain.metrixAddVarName(var arr: TStringArray; varName: String);
var
  len: integer;
begin
  len := Length(arr);
  setLength(arr, len+1);
  arr[len] :=  varName;
end;

procedure TfrmMain.setPlcInPortCount(i : integer);
begin
  plcInPortCount := i;
end;

procedure TfrmMain.setPlcOutPortCount(i : integer);
begin
  plcOutPortCount := i;
end;

function TfrmMain.getMetrixInVarNames():TSTringArray;
begin
  result := metrixInVarNames;
end;

function TfrmMain.getMetrixOutVarNames():TSTringArray;
begin
  result := metrixOutVarNames;
end;

function TfrmMain.getPlcInPortCount():integer;
begin
  result := plcInPortCount;
end;

function TfrmMain.getPlcOutPortCount():integer;
begin
   result := plcOutPortCount;
end;

procedure TfrmMain.Vilagitas_BE();   //PM-25-0030
begin
  PLC_set(O_Vilagitas);
end;

procedure TfrmMain.Vilagitas_KI();   //PM-25-0030
begin
  PLC_reset(O_Vilagitas);
end;

procedure TfrmMain.Tisztitas_BE();   //PM-25-0030
begin
  PLC_set(O_LefujasBE);
end;

procedure	TfrmMain.Tisztitas_KI();   //PM-25-0030
begin
  PLC_Reset(O_LefujasBE);
end;


procedure TfrmMain.Motor_BE();           //PM-25-0030
var
  MStart: AnsiString;
begin
  PLC_set(O_MotorStart);
////  PLC_Set(O_Motor2);
//  MStart := 'xx';
//
//  if not (Sender = btnMotorBE_Bal) then
//  begin
//    SetMotorSpeed(DCMotorSpeed);
//    if DCMotorSpeed < 0 then
//      MStart[1] := #$E1
//    else
//      MStart[1] := #$E0;
//    MStart[2] := AnsiChar(Round(Abs(127 / 100 * DCMotorSpeed)));
//  end
//  else
//  begin                      //default
//    SetMotorSpeed(-DCMotorSpeed2);
//    if DCMotorSpeed2 < 0 then
//      MStart[1] := #$E0
//    else
//      MStart[1] := #$E1;
//    MStart[2] := AnsiChar(Round(Abs(127 / 100 * DCMotorSpeed2)));
//
//  end;
//
//
//  JRKComm.WriteBuf(MStart[1], 2); //start motor
end;

procedure TfrmMain.Motor_KI();               //PM-25-0030
begin
  PLC_Reset(O_MotorStart);
//  PLC_ReSet(O_Motor05);
//  PLC_ReSet(O_Motor2);
 // SetMotorSpeed(0);         //24.01.22.
//  sleep(20);
//  PLCComm.WriteText('MDS*');  //DC Motor Stop
//  sleep(20);
//  PLCComm.WriteText('MDS*');  //DC Motor Stop
//  Sleep(20);
//
//  JRKComm.Writetext(#$ff); //start motor
end;

function TfrmMain.MotorToNextPos(): boolean;       //PM-25-0030
var
  isEdgeUP: boolean;
begin
  //ToDo: Tesztelni: Motor forgatása következő felfutó élig jeladón.
  result := false;
  Motor_BE();     //Forgás be
  isEdgeUP := not prevMotorPos and isRotationInPosition();
  prevMotorPos := isRotationInPosition();
  if not isEdgeUP then Exit
    else begin Motor_KI(); result := true; end;

end;

procedure TfrmMain.LedStart_1_BE();  //PM-25-0030
begin
  PLC_set(O_LedG1);
end;

procedure TfrmMain.LedStart_1_KI();  //PM-25-0030
begin
  PLC_Reset(O_LedG1);
end;

procedure TfrmMain.LedStart_2_BE();  //PM-25-0030
begin
  PLC_set(O_LedG2);
end;

procedure	TfrmMain.LedStart_2_KI();  //PM-25-0030
begin
  PLC_Reset(O_LedG2);
end;

procedure TfrmMain.LedSTOP_BE();     //PM-25-0030
begin
  PLC_set(O_LedSG);
end;

procedure TfrmMain.LedSTOP_KI();     //PM-25-0030
begin
  PLC_Reset(O_LedSG);
end;

function TfrmMain.isItNewMseq(): boolean;             //PM-25-0024
begin
  NewMSeq := getMseq() <> LastM_seq;
  LastM_seq := getMseq();
  result := NewMSeq;

end;

function TfrmMain.isMachineWaitingForPart(): Boolean;     //PM-25-0024
begin
  result := (getMseq() = 0) or (getMseq() = 10);
end;

//------------------------------------------------------------------------------------------
//---EB-0749 Link Shaft, LPD--------------------------------------------------------------
//------------------------------------------------------------------------------------------


procedure TfrmMain.PLC_Proc(Sender: TObject);
var
  i: integer;
  lastMode : boolean;

begin
  if not progSetupDone then exit;


  //LedRefresh();
//---1. Vész stop ellenörzés------------------------------------------------------------------
  if isEmergency() and (getMseq() <> 3000) then
    begin
        resetAllOutpts();
        setMseq(3000); //Stop Gombra vár
        SetUzenet('Fényfüggöny vagy vészstop benyomva! -> Ciklus megszakítva. ', piros);      //  ' Emergency STOP:'
        exit;
    end;

//---2. m_seq váltás ellenörse------------------------------------------------------------------
  if isItNewMseq() then
  begin
    setOutsWritten(false);
    M_Timer := GetTickCount;
    debugListMseq(getMseq());
  end;


//---Stop gomb ell----------------------------------------------------------------------------
  if isStopRequested() then
    begin
      if RobotMod then resetReadyToRobot();
      stopRequested();
      exit;
    end;

//---Alkatrész kivétel ellenörzése------------------------------------------------------------

//---Váltás robot és manuális mód közt--------------------------------------------------------
  if (isMachineWaitingForPart()) then    //Ha a gép üzemkész és várakozik mérésre vagy kalibrálásra.
    begin
      if not isWpInMachine()then btnRCalibStart.Enabled := true else btnRCalibStart.Enabled := false;
      if cbAutoLogout.Checked then CheckAutoLogout(nil);
      switchMode();
      if (getMseq() = 0) then setMseq(10);  //Robot és manuális mód is 10-es lépéssel indul
      if isCalibNeeded() then kalkov(nil);

    end else btnRCalibStart.Enabled := false;

//---Folyamatos jelek kezelés robot módban--------------------------------------------------------
  if RobotMod then
    begin
      if isCalibNeededSoon() then setCalibNeededToRobot() else  resetCalNeededToRobot();
      if not isWpInMachine() then resetAllResultsToRobot();
      if isMachineWaitingForPart() then
        if isWPinPosition() then setPartPresentToRobot()
          else resetPartPresentToRobot();
      if not isAirSupplyAboveMin then begin resetReadyToRobot(); exit; end;

//    if isMachineWaitingForPart() then resetBusyToRobot() else setBusyToRobot();
      setReadyToRobot();
    end
  else resetAllRobotOutputs();

 //FF Check
  FFCheck(getMseq());


//----Mozgás/Mérés/Kalibrálás lépések végrehajtása--------------------------------------------
  case getMseq() of
    10..1000:
      PLC_Proc_Measure(Sender);
    2000..2999:
      PLC_Proc_RoughnessCalib();
    3000..4000:
      PLC_Proc_ShutDown();
  end;
 //------------------------------------------------Mozgás/Mérés/Kalibrálás lépések végrehajtása
end;


procedure TfrmMain.stopRequested();                             //PM-25-0024
begin
  SetUzenet('STOP', clYellow);
  setMseq(3020);
  disableStart();
//  if (m_seq < 3000) then begin m_seq := 3020; end;
//  stopRequest := false;
end;

function TfrmMain.isCalibNeeded(): Boolean;                    //PM-25-0024
begin
  if k_seq = 1 then
  begin
    result := true;
    exit;
  end;

  if (k_seq = 0) and ((KalibralniMost <= Now) or (Kalibralni <= 0)) then
    Result := true
  else
    result := false;
end;

function TfrmMain.isAirSupplyAboveMin(): boolean;      //PM-25-0030
begin
  result := StrToFloat(NyomasTabla.Cells[2,1]) >= StrToFloat(NyomasTabla.Cells[3,1]);
end;

function TfrmMain.isCalibNeededSoon(): Boolean;                    //PM-25-0024
begin
  Result := Kozel_a_kalib;
end;

procedure TfrmMain.setCalibNeededToRobot();                    //PM-25-0024
begin
   SetR2(RI_CalNEEDED);
end;

procedure TfrmMain.resetCalibNeededToRobot();                    //PM-25-0024
begin
   resetR2(RI_CalNEEDED);
end;

procedure TfrmMain.calResultReset();                     //PM-25-0024
begin
  calResult.calib := false;
  calResult.min := false;
  calResult.max := false;
  calResult.status := 'notCalibrated';
  if AlsoMintaEllenorzes.Checked or FelsoMintaEllenorzes.Checked then
    calResult.status := calResult.status + 'notValidatedBy';
  if AlsoMintaEllenorzes.Checked then
    calResult.status := calResult.status + 'Min';
  if FelsoMintaEllenorzes.Checked then
    calResult.status := calResult.status + 'Max';

end;

function TfrmMain.isCalibrationOK(): boolean;            //PM-25-0024
begin
  result := calResult.calib;
  if (not calResult.min) and AlsoMintaEllenorzes.checked then
    Result := false;
  if (not calResult.max) and FelsoMintaEllenorzes.checked then
    Result := false;

end;


procedure TfrmMain.PLC_Proc_Measure(Sender: TObject);       //PM-25-0024
var
  i: integer;
  resultColor : TColor;
  result: string;
begin
//  if NewMSeq then test(IntToStr(k_seq));

  case getMseq() of


    10:   //10.LÉPÉS: Kézi üzem - START
      begin
//        if isItNewMseq() then FFKi();     ToDo: torolni ha nem kell

        if isRCalibRequested() then
              begin
                setOutsWritten(true);
                setMseq(2000);
                exit;
              end;

        if isWPinPosition() then
          begin
            SetUzenet('Vegye ki az alkatrészt a gépből és olvasson kódot.', clBlack);
            btnCodeRead.Enabled := false;

            setCodeReadReqest(false);
            clearDMC();

            exit;
          end
        else
          begin
            SetUzenet('-ciklusDesc- előtt olvasson kódot', clBlack);
            btnCodeRead.Enabled := true;



            if isStepConditionOk(10) then
              begin
                setOutsWritten(true);
                setMseq(11);
                exit;
              end;
          end;
      end;

    11:
      begin
        if not isCodeOK() then
          begin
            SetUzenet('Kódolvasás...', clBlack);
            btnCodeRead.Enabled := false;
            codeReading();

            exit;
          end
        else
          begin
            if isWPinPosition() or isStartableWithoutPart() then
              begin
                SetUzenet('Startra vár', clBlack);
                btnCodeRead.Enabled := false;
                enableStart();
              end
            else
              begin
                SetUzenet(lblDMC.Caption + ' jelű darabra vár', clBlack);
                btnCodeRead.Enabled := true;
                disableStart();

                 //Ha új kódot akar olvasni a user
                if isCodeReadRequested() then begin setMseq(10); clearDMC(); setCodeReadReqest(true); exit; end;
              end;




            //Mérés start ha minden stimmel
            if(isStepConditionOk(11)) then
              begin                 //kimenetek vezérlése a lépésnek megfelelően
                SetUzenet('10. START', clBlack);  //<---Üzenet lépésről
                LedRefresh('START');
                setCycletype(k_seq);
                startRequest := false;
                Levego_BE();
                setOutsWritten(true);
                disableStart();
                setMseq(30);
                exit;
              end;
          end;
      end;

    30:   //30.LÉPÉS: Kézi üzem - Indítási feltételek ellenörzése
      begin
        if(isStepConditionOk(30)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('30. Indítási feltételek ellenörzése', clBlack);  //<---Üzenet lépésről
            setOutsWritten(true);
            setMseq(40);
            exit;
          end;

      end;


    40:   //40.LÉPÉS: Kézi üzem - LEDek bekapcsolása
      begin
        if(isStepConditionOk(40)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('40. LEDek bekapcsolása', clBlack);  //<---Üzenet lépésről
            setOutsWritten(true);
            setMseq(50);
            exit;
          end

      end;


    50:   //50.LÉPÉS: Kézi üzem - Szenzor elhúzás
      begin
        if(isStepConditionOk(50)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('50. Szenzor elhúzás', clBlack);  //<---Üzenet lépésről
            HosszElhuzas_BE();
            setOutsWritten(true);
            setMseq(60);
            exit;
          end;

      end;


    60:   //60.LÉPÉS: Kézi üzem - Csúcstisztítás BE
      begin
        if(isStepConditionOk(60)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('60. Csúcstisztítás BE', clBlack);  //<---Üzenet lépésről
            Tisztitas_BE();
            setOutsWritten(true);
            setMseq(70);
            exit;
          end;
      end;


    70:   //70.LÉPÉS: Kézi üzem - Csúcs zár
      begin
        if(isStepConditionOk(70)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('70. Csúcs zár', clBlack);  //<---Üzenet lépésről
            Csucs_Zar();
            setOutsWritten(true);
            setMseq(80);
            exit;
          end;
      end;


    80:   //80.LÉPÉS: Kézi üzem - Csúcsfurat tisztítás KI
      begin
        if(isStepConditionOk(80)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('80. Csúcsfurat tisztítás KI', clBlack);  //<---Üzenet lépésről
            Tisztitas_KI();
            setOutsWritten(true);
            setMseq(90);
            exit;
          end;
      end;


    90:   //90.LÉPÉS: Kézi üzem - Munkadarab BE
      begin
        if(isStepConditionOk(90)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('90. Munkadarab BE', clBlack);  //<---Üzenet lépésről
            Darab_BE();
            setOutsWritten(true);
            setMseq(100);
            exit;
          end;
      end;


    100:   //100.LÉPÉS: Kézi üzem - Hosszmérő elhúzás KI
      begin
        if(isStepConditionOk(100)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('100. Hosszmérő elhúzás KI', clBlack);  //<---Üzenet lépésről
            HosszElhuzas_KI();
            setOutsWritten(true);
            setMseq(110);
            exit;
          end;
      end;


    110:   //110.LÉPÉS: Kézi üzem - Motor forgatás
      begin
        if(isStepConditionOk(110)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('110. Motor forgatás', clBlack);  //<---Üzenet lépésről
            startToWatchRotPozEdge();
            Forgas_START();
            setOutsWritten(true);
            setMseq(120);
            exit;
          end;
      end;


    120:   //120.LÉPÉS: Kézi üzem - Mérés/Kalibrálás
      begin
        countRotPozEdge('DOWN');
        if(isStepConditionOk(120)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('120. -ciklusDesc-', clBlack);  //<---Üzenet lépésről
            startMeas();


            setOutsWritten(true);
            setMseq(130);
            exit;
          end;
      end;


    130:   //130.LÉPÉS: Kézi üzem - Mérés STOP
      begin
        countRotPozEdge('DOWN');
        if(isStepConditionOk(130)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('130. Mérés/Kalibrálás STOP', clBlack);  //<---Üzenet lépésről
            stopMeas();
            setOutsWritten(true);
            setMseq(140);
            exit;
          end;
      end;


    140:   //140.LÉPÉS: Kézi üzem - Motor megállítás
      begin
        if(isStepConditionOk(140)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('140. Motor megállítás', clBlack);  //<---Üzenet lépésről
            Forgas_STOP();
            setOutsWritten(true);
            setMseq(150);
            exit;
          end;
        end;


    150:   //150.LÉPÉS: Kézi üzem - Hosszmérő elhúzás BE
      begin
        if(isStepConditionOk(150)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('150. Hosszmérő elhúzás BE', clBlack);  //<---Üzenet lépésről
            HosszElhuzas_BE();
            setOutsWritten(true);
            if (SJ220VanBox.checked and (k_seq = 0) and isRMeasNeeded()) then setMseq(160)
              else setMseq(170);
            exit;
          end;
      end;


    160:   //160.LÉPÉS: Kézi üzem - Érdesség mérés
      begin
        if(isStepConditionOk(160)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('160. Érdesség mérés', clBlack);  //<---Üzenet lépésről
            StartSJ220();
            setOutsWritten(true);
            setMseq(170);
            exit;
          end;
      end;


    170:   //170.LÉPÉS: Kézi üzem - Munkadarab KI
      begin
        if(isStepConditionOk(170)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('170. Munkadarab KI', clBlack);  //<---Üzenet lépésről
            Darab_KI();
            if not isRotationInPosition() then begin btnMotorToNextPosClick(nil); Sleep(500) end;
            setOutsWritten(true);
            setMseq(180);
            exit;
          end;
      end;
//   171: //171: pozícira forgás munkadarabbal együtt
//    begin
//        if(isStepConditionOk(171)) then
//        begin
//          if not isRotationInPosition() then begin btnMotorToNextPosClick(nil); Sleep(500) end;
//          setOutsWritten(true);
//          setMseq(180);
//          exit;
//        end;
//    end;


    180:   //180.LÉPÉS: Kézi üzem - Letolás be
      begin
        if(isStepConditionOk(180)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('180. Letolás be', clBlack);  //<---Üzenet lépésről
            Letolas_BE();
            setOutsWritten(true);
            setMseq(190);
            exit;
          end;
      end;


    190:   //190.LÉPÉS: Kézi üzem - Munkadarab űlékre
      begin
        if(isStepConditionOk(190)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('190. Csúcs nyit', clBlack);  //<---Üzenet lépésről
            Csucs_Nyit();
            setOutsWritten(true);
            setMseq(210);
            exit;
          end;
      end;

    210:   //210.LÉPÉS: Kézi üzem - MD. letoló vissza
      begin
        if(isStepConditionOk(210)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('210. MD. letoló vissza', clBlack);  //<---Üzenet lépésről
            Letolas_KI();
            setOutsWritten(true);
            setMseq(220);
            exit;
          end;
      end;


    220:   //220.LÉPÉS: Kézi üzem - Nyomógomb ledek kikapcsolása
      begin
        if(isStepConditionOk(220)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('220. Mérés kiértékelése', clBlack);  //<---Üzenet lépésről
            LedOFF();
            setOutsWritten(true);
            evaluateMeas(nil);
            setMseq(230);
            exit;
          end;
      end;


    230:   //230.LÉPÉS: Kézi üzem - Fényfüggöny ki
      begin
        if(isStepConditionOk(230)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően

            result := getJudgement();
            if RobotMod then sendResultsToRobot(result);

            if result = 'Ok' then resultColor := clGreen
              else resultColor := clRed;

            SetUzenet('230. Kész. Minősítés: ' + result +  '. Alkatrész kivehető', resultColor);  //<---Üzenet lépésről
            setMseq(240);

            setOutsWritten(true);

          end;
      end;

    240:   //240.LÉPÉS: Alkatrész kivételre vár
      begin
      if isWPinPosition() then
      begin
        btnStart.Enabled:=true;
        btnStart.Caption:='Ismétel';
        if isStartRequested() then
          begin
            setBackKseq(cycleType);
            setMseq(11);
            startRequest:= true;
            setOutsWritten(true);
          end;
      end;


      if(isStepConditionOk(240)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('240. Alkatrész kivéve', clBlack);  //<---Üzenet lépésről
            btnStart.Enabled:=false;
            btnStart.Caption:='START';
            DMC := '';
            DMC_OK := false;
            lblDMC.Caption := 'no code';

//            E_Betolt(Sender);
            setOutsWritten(true);
            setMseq(0);
          end;
      end;

  end;
end;

procedure TfrmMain.sendResultsToRobot(resultStr : string);                 //PM-25-0030
begin
  if resultStr <> 'Ok' then
    begin
      if not calibCycle then
        begin
          resetWpOkToRobot();
          setWpNotOkToRobot();
        end
      else
        begin
          resetCalOkToRobot();
          setCalNotOkToRobot();
          resetWpOkToRobot();
          setWpNotOkToRobot();
        end;
    end
  else
    begin
      if not calibCycle then
        begin
          resetWpNotOkToRobot();
          setWpOkToRobot();
        end
      else
        begin
          setCalOkToRobot();
          resetCalNotOkToRobot();
          setWpOkToRobot();
          resetWpNotOkToRobot();
        end;
    end;

end;

procedure TfrmMain.enableStart();                  //PM-25-0030
begin
  btnStart.Enabled := true;
//  btnRCalibStart.Enabled := true;
  possibleToStart := true;
end;


procedure TfrmMain.disableStart();                 //PM-25-0030
begin
  btnStart.Enabled := false;
//  btnRCalibStart.Enabled := false;
  possibleToStart := false;
end;


procedure TfrmMain.setMseq(newVal: integer);      //PM-25-0030
begin
  m_seq := newVal;
end;

function TfrmMain.getMseq(): integer;             //PM-25-0030
begin
  Result := m_seq;
end;

procedure TfrmMain.setOutsWritten(b: boolean);     //PM-25-0030
begin
  outsWritten := b;
end;

function TfrmMain.getOutsWritten(): Boolean;        //PM-25-0030
begin
  Result := outsWritten;
end;

procedure TfrmMain.PLC_Proc_ShutDown();      //PM-25-0024
var
  i: integer;
begin
///////////////////////////////////////////////////////////////////////////////
////////////////Alapra állás hiba esetén///////////////////////////////////////
///////////////////////////////////////////////////////////////////////////////
  case getMseq() of
    3000:   //3000.LÉPÉS: Kézi üzem - Alapra álláshoz nyomj STOP-ot!
      begin
        if(isStepConditionOk(3000)) then
          begin  //STOP-gomb automatikusan átrakja m_seq=3020-ba.
            if isMachineBased() then begin setMseq(0); exit; end;

            SetUzenet(lblUzenet.caption +  'Alapra álláshoz nyomj STOP-ot!', clWhite);  //<---Üzenet lépésről
            setOutsWritten(true);
            stopMeas();
            exit;
          end
      end;

    3020:   //3020.LÉPÉS: Kézi üzem - Hosszmérő elhúzás BE
      begin
        if(isStepConditionOk(3020)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            if isMachineBased() then begin setMseq(0); exit; end;
            SetUzenet('3020. Alapra állás: Hosszmérő elhúzás BE', clBlack);  //<---Üzenet lépésről
            LedRefresh('STOP');
            Tisztitas_KI();
            FFBe();
            Levego_BE();
            HosszElhuzas_BE();
            setOutsWritten(true);
            setMseq(3030);
            exit;
          end

      end;


    3030:   //3030.LÉPÉS: Kézi üzem - Forgás STOP
      begin
        if(isStepConditionOk(3030)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('3030. Alapra állás: Forgás STOP', clBlack);  //<---Üzenet lépésről
            Forgas_STOP();
            setOutsWritten(true);
            setMseq(3040);
            exit;
          end;

      end;


    3040:   //3040.LÉPÉS: Kézi üzem - Alkatrész ki
      begin
        if(isStepConditionOk(3040)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('3040. Alapra állás: Alkatrész ki', clBlack);  //<---Üzenet lépésről
            Darab_KI();
            if not isRotationInPosition() then btnMotorToNextPosClick(nil);
            setOutsWritten(true);
            setMseq(3050);
            exit;
          end;
      end;


    3050:   //3050.LÉPÉS: Kézi üzem - Csúcs nyit
      begin
        if(isStepConditionOk(3050)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('3050. Alapra állás: Letolás be', clBlack);  //<---Üzenet lépésről

            Letolas_BE();
            setOutsWritten(true);
            setMseq(3060);
            exit;
          end

      end;


    3060:   //3060.LÉPÉS: Kézi üzem - Alkatrészt letol
      begin
        if(isStepConditionOk(3060)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('3060. Alapra állás: Alkatrészt letol...(várakozás)', clBlack);  //<---Üzenet lépésről
            Csucs_Nyit();
            setOutsWritten(true);
            setMseq(3080);
            exit;
          end
      end;


//    3070:   //3070.LÉPÉS: Kézi üzem - Vár
//      begin
//        if(isStepConditionOk(3070)) then
//          begin                 //kimenetek vezérlése a lépésnek megfelelően
//            Sleep(500);    //ToDo: Kitesztelni mennyi ideig kell a letolást vezérelni.
//            setOutsWritten(true);
//            setMseq(3080);
//            exit;
//          end
//      end;


    3080:   //3080.LÉPÉS: Kézi üzem - Alkatrész letolás ki
      begin
        if(isStepConditionOk(3080)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('3080. Alapra állás: Alkatrész letolás ki', clBlack);  //<---Üzenet lépésről
            Letolas_KI();
            setOutsWritten(true);
            setMseq(3110);
            exit;
          end
      end;


//    3090:   //3090.LÉPÉS: Kézi üzem - Forgás alapra
//      begin
//        if(isStepConditionOk(3090)) then
//          begin                 //kimenetek vezérlése a lépésnek megfelelően
//            if not isRotationInPosition then
//            begin
//              SetUzenet('3090. Alapra állás: Forgás alapra', clBlack);  //<---Üzenet lépésről
//              Forgas_START();
//            end;
//            setOutsWritten(true);
//            setMseq(3100);
//            exit;
//          end
//      end;
//
//
//    3100:   //3100.LÉPÉS: Kézi üzem - Forgás stop
//      begin
//        if(isStepConditionOk(3100)) then
//          begin                 //kimenetek vezérlése a lépésnek megfelelően
//            SetUzenet('3100. Alapra állás: Forgás stop', clBlack);  //<---Üzenet lépésről
//            Forgas_STOP();
//            setOutsWritten(true);
//            setMseq(3110);
//            exit;
//          end
//      end;


    3110:   //3110.LÉPÉS: Kézi üzem - Fényfüggöny ki
      begin
        if(isStepConditionOk(3110)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('3110. Alapra állás: Fényfüggöny ki', clBlack);  //<---Üzenet lépésről
            LedOFF();
            setOutsWritten(true);
            setMseq(0);
            exit;
          end
      end;
  end;
end;

procedure TfrmMain.PLC_Proc_RoughnessCalib();      //PM-25-0030
begin
  case getMseq() of
    2000:   //2000.LÉPÉS: Kézi üzem - Érdesség kalibrálás start
      begin
        if(isStepConditionOk(2000)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('2000. Érdesség kalibrálás start', clBlack);  //<---Üzenet lépésről
            setOutsWritten(true);
            setMseq(2010);
            exit;
          end;
      end;


    2010:   //2010.LÉPÉS: Kézi üzem - Szenzor elhúzás
      begin
        if(isStepConditionOk(2010)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('2010. Szenzor elhúzás', clBlack);  //<---Üzenet lépésről
            HosszElhuzas_BE();
            setOutsWritten(true);
            setMseq(2020);
            exit;
          end;
      end;


    2020:   //2020.LÉPÉS: Kézi üzem - Csúcstisztítás BE
      begin
        if(isStepConditionOk(2020)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('2020. Munkadarab BE', clBlack);  //<---Üzenet lépésről
            Darab_BE();
            setOutsWritten(true);
            setMseq(2030);
            exit;
          end;
      end;


    2030:   //2030.LÉPÉS: Kézi üzem - Csúcs zár
      begin
        if(isStepConditionOk(2030)) then
          begin                 //kimenetek vezérlése a lépésnek megfelelően
            SetUzenet('2030. Várakozás: Végezze el az érdességmérő kalibrálását majd nyomjon STOP-ot', clBlack);  //<---Üzenet lépésről
            setOutsWritten(true);
            exit;
          end;
      end;

  end;
end;

procedure TfrmMain.startMeas();              //PM-25-0024
begin
//Tapintó adatok olvasása az LVDT() függvényben történik, melyet a TX_timerhez
//rendelt TxStartM hív meg minden lefutásakor. Az LVDT()-ben van egy if, ami
//az r_puff-ba tölti a tapintó adatokat ha HS=2 és mx<mx_meresszam
  mx := 0;
  HS := 2;
end;



procedure TfrmMain.stopMeas();              //PM-25-0024
begin
//Tapintó adatok csak addig kerülnek át az r_puff-ba amíg Mx<Mx_meresszam
//Mx automatikusan inkrementálódik minden tapintó oolvasásnál, de HS<>1-gyel
//biztosan elkerülhető az r_puff akaratlan írása.

  mxTemp := mx;
  HS := 1;
end;

procedure TfrmMain.evaluateMeas(Sender: TObject);      //PM-25-0024: MSEQ50 renamed
var
  s: string;
  i, k, xs: integer;
begin
  if TMPEnabled.Visible and TMPEnabled.Checked then
  begin
    if k_seq = 1 then
      edtetalonc.Text := FormatFloat('0.00', TMPCMeter)  //kalibráláskor állítja be az etalon hőfokát
    else
      edtDarabC.Text := FormatFloat('0.00', TMPCMeter);  //darab mérés vagy validálás darab hőfok
  end;

   // ******** mérés kiértékelés
  begin                 //nem teszt
    uz0 := -1; // üzi lekezelve

   //Rz kezelés
    if RzOk1 then
      ErdessegClear1(0);         //db számláló =0, mehet a NC1 számlálás max-ig
    if RzOk2 then
      ErdessegClear2(0);         //db számláló =0          NC2
    if RzOk3 then
      ErdessegClear3(0);         //db számláló =0          NC2

    RzOk1 := false;
    RzOk2 := false;
    RzOk3 := false;

    case AktCNC of
      1:
        begin
          Ra := RaTemp1;
          Rz := RzTemp1;
          RMax := RMaxTemp1;
        end;
      2:
        begin
          Ra := RaTemp2;
          Rz := RzTemp2;
          RMax := RMaxTemp2;
        end;
      3:
        begin
          Ra := RaTemp3;
          Rz := RzTemp3;
          RMax := RMaxTemp3;
        end;
    end;

        ////////////////////////////////////////
    mx := mxTemp;
//    for i:=0 to mx do


    FTUnit.mx := mx;
    try
      Szamitas(1);
    except
      ;
    end;            //mérés kiértékelése

    DatetimeToString(s, 'ss.z', now - ciklusIdo);
    Label9.Caption := 'Cykl: ' + s + 'sec';

  end;

  case k_seq of
    0:   //darab mérés
      begin
        increment_db(true);       //darabszámláló incremet
        try
          Audi2D := DMC;
          mert_mentesMind(Sender);     //mentes, ha nem kalibrálás

          for k := 1 to et_sor do     //PM-25-0024
            if (etabla.RowHeights[k] > 0) and (leftstr(etabla.Cells[17, k] + '0', 1) > '1') then
              inc(xs);  //Csak látható NOK sorok számlálás


          AudiECode := xs; // Piros     //PM-25-0024
          //if AudiConnection.Connected and not AudiLog1.active then
          if MySQL_Eng.checked and AudiConnection.Connected then AudiNaplo_t16(Audi2D, AudiECode);    //PM-25-0024


        finally
        end;

        if (robotErrCnt > 0) then
        begin
          if DMCKell.Checked and not DMC_OK then
//          setR2(RI_WpNOK); //selejt
            SxSTabla(Sender);
          lblUzenet.Caption := MSS('M0096', M0096); //+'  '+DMC;      //Munkadarab (NOk):'
        end
        else if DMCKell.Checked and not DMC_OK then     //
        begin
          Assert(NDebug, '>>');
//          setR2(RI_WpNOK);    //selejt
          SxSTabla(Sender);     //selejt tároló
          lblUzenet.Caption := MSS('M0098', M0098);           //Munkadarab karanténbe: DMC hiba';   //#
        end
        else
        begin
//          setR2(RI_WpOK);   //Jó db
          lblUzenet.Caption := MSS('M0099', M0099);           //Munkadarab (Ok):'
        end;

        ShiftTend;

      end;

    1:    //kalibrálás
      begin
        btnKalibNull.Enabled := true;

        if cbEtalonDiagram.Checked then
          EtalLogAppend(Sender);

        //DMC ellenőrzés
        if not ((DMC = EtalonID.Text) or not EtalonEll.Checked or (EtalonID.Text = dmcTest.Text)) then
        begin   //(etalon ID hiba)  Hibás etalon DMC
          if RobotMod then
            dmcNotokToRobot();

          s := MSS('M0107', M0107) + EtalonID.Text;  //ezt használd:
          if not RobotMod then MSG_DLG('x', s, mtError);    //PM-25-0030
          etabla.Refresh;
          exit;

        end;

        if RobotMod then
          dmcOkToRobot();

        btnKalibNull.Enabled := true;

        calResult.calib := kteszt_AF(1);

        if calResult.calib then               //(etalon ID oké), kalibrálás
        begin //OK
          KalibNaplo('Ok');      //Kalib., ell. OK'
          MetrixAut_kal(Sender);
          calResult.status := 'calibrated';
          if (AlsoMintaEllenorzes.Checked) then
          begin
            k_seq := 2;
            calResult.status := 'notValidated';
            exit;
          end;

          if (FelsoMintaEllenorzes.Checked) then
          begin
            k_seq := 3;
            calResult.status := 'notValidated';
            exit;
          end;
          Kalibralva;
          SetUzenet(MSS('M0104', M0104), Zold);  //Mérőállomás kalibrálva.';
          M_Timer := GetTickCount + 3000;
          k_seq := 0;
          exit;
        end
        else
        begin
          KalibNaplo('NOk');      //Kalib., ell. OK'
          calResultReset();
          calResult.status := 'calibrationFailed';
          if not RobotMod then MSG_DLG('M0106', M0106, mtError);         //Kalibrálás a nagy eltérés miatt nem engedélyezett.'+#13+' Próbálj újra kalibrálni!!'
          etabla.Refresh;
          exit;
        end;
      end;

    2:
      begin
        if not ((DMC = ValMinID.Text) or not EtalonEll.Checked or (ValMinID.Text = dmcTest.Text)) then
        begin //ValminID hibás!!
          RobotUzemKi(Sender);
          s := MSS('M0111', M0111) + lblDMC.Caption;
          MSG_DLG('x', s, mtError);
          exit;
        end;

        calResult.min := kteszt_AF(2);
        //(val. min ID oké) min. validálás
        if calResult.min then
        begin //OK
          ValidMinClear(Sender);             //todo megnézni mire használja
          if not FelsoMintaEllenorzes.checked then
          begin
            Kalibralva; // ha
            SetUzenet(MSS('M0201', M0201), Zold);     // kalibrálva, validálva
            M_Timer := GetTickCount + 3000;
            k_seq := 0;
            calResult.status := 'calibratedAndValidatedByMin';
            exit;
          end
          else
            k_seq := 3;
          exit;
        end;

        if (not calResult.min) and ValidalasIsmetles.Checked then
        begin
          SetUzenet(MSS('x', ' Alsó minta validálás a nagy eltérés miatt sikertelen.\n  Próbáld újra a validálást!  Val.min:' + ValMinID.Text), Piros);
          calResult.min := false;
          calResult.status := 'minFailed';
          M_Timer := GetTickCount + 1000;
//          K_seq := 2;       //ismétlés
          exit;
        end;

        //Val min Notok
        SetUzenet(MSS('M010', M0110), Piros);       //Alsó minta validálás a nagy eltérés miatt sikertelen.'+#13+' Próbálj újra kalibrálni!!'
        calResult.min := false;
        calResult.status := 'minFailed';
        M_Timer := GetTickCount + 1000;
//        K_seq := 0;
        exit;

      end;

    3:
      begin
        if not ((DMC = ValMaxID.Text) or not EtalonEll.Checked or (ValMaxID.Text = dmcTest.Text)) then
        begin             //ValminID hibás!!
          RobotUzemKi(Sender);
          calResult.max := false;
          calResult.status := 'maxFailed';
          s := MSS('M0113', M0111) + lblDMC.Caption;        //Hibás Max. Validáló DCM:'
          MSG_DLG('x', s, mtError);
          exit;
        end;

        calResult.max := kteszt_AF(3);

        //(val. max ID oké) max. validálás
        if calResult.max then
        begin //OK
          ValidMaxClear(Sender);
          Kalibralva; // ha
          calResult.status := 'calibratedAndValidatedByMinMax';
          SetUzenet(MSS('M0201', M0201), Zold);     // kalibrálva, validálva
          M_Timer := GetTickCount + 2000;
          k_seq := 0;
          exit;
        end;

        //Val max Not OK
        if (not calResult.max) and ValidalasIsmetles.Checked then
        begin           //Val max. ismétlés
          SetUzenet(mss('x', ' Felső minta validálás a nagy eltérés miatt sikertelen.\n  Próbáld újra a validálást!  Val.max:' + ValMaxID.Text), Piros);
          calResult.status := 'maxFailed';
//          K_seq := 3;
          M_Timer := GetTickCount + 2000;
          exit;
        end;

        SetUzenet(MSS('M0112', M0112), Piros);     //Felső minta validálás a nagy eltérés miatt sikertelen.'+#13+' Próbálj újra kalibrálni!!'
        M_Timer := GetTickCount + 1000;
        calResult.max := false;
        calResult.status := 'maxFailed';
//        k_seq := 0;
        exit;
      end;     //3:
  end;
//  k_seq := 0;

end;

procedure TfrmMain.switchMode();     //PM-25-0024
begin
  if Robot2Inp(RO_DoorClosed) then  RobotUzemBe(nil)
  else RobotUzemKi(nil);

end;

procedure TfrmMain.dmcOkToRobot();                    //PM-25-0024
begin
  //TodO: Robot DMC OK to robot SetR2(RI_DmcOK);
end;

procedure TfrmMain.setjumpToNextStep(b: boolean);                  //PM-25-0030
begin
  jumpToNextStep := b;
end;


function TfrmMain.isjumpToNextStep(): boolean;           //PM-25-0030
begin
  Result:=jumpToNextStep;
  jumpToNextStep := false;
end;

procedure TfrmMain.dmcNotokToRobot();                    //PM-25-0024
begin
  //TodO: Robot DMC NotOK to robot ResetR2(RI_DmcOK);
end;

//---I/O olvasás/vezérlés--------------------------------------------------------

function TfrmMain.isMachineBased(): boolean;		//PM-25-0030
begin
    Result := isWpOUT() and isStockOPEN() and isRotationInPosition() and not ispushDownActive() and isAirSupplyAboveMin();
end;

function TfrmMain.isWPinPosition: boolean;		//PM-25-0030
begin
  Result := PLCInp(I_darabUlek);
end;

function TfrmMain.isWpOUT(): boolean;		//PM-25-0030
begin
    Result := PLCInp(I_darabKINT) and not PLCInp(I_darabBENT);
end;

function TfrmMain.isWpIN(): boolean;		//PM-25-0030
begin
  Result := PLCInp(I_darabBENT) and not PLCInp(I_darabKINT);
end;

function TfrmMain.isStockOPEN(): boolean;		//PM-25-0030
begin
  Result := PLCInp(I_CsucsNYITVA) and not PLCInp(I_CsucsZARVA);
end;

function TfrmMain.isStockCLOSED(): boolean;		//PM-25-0030
begin
  Result := PLCInp(I_CsucsZARVA) and not PLCInp(I_CsucsNYITVA);
end;

function TfrmMain.isRotationInPosition(): boolean;		//PM-25-0030
begin
  Result := PLCInp(I_MotorPOZ);

end;


function TfrmMain.isEmOK(): boolean;            //PM-25-0030
begin
  result := PLCInp(I_EmOK);
end;

function TfrmMain.isEmergency(): boolean;		//PM-25-0030
begin
  if cbEmCounting.checked then
    begin
      //-Harmadik hibára kapcsol csak--------
      if (not PLCInp(I_EmOK)) then
        begin
          inc(EM_cnt);
        end
        else
        begin
          EM_Cnt := 0;   //EM_NOK keyence inverz 2019.10.29.
        end;
        Result := (EM_cnt > StrToInt(edtEmCount.Text));
    end
  else
    begin
      //-Első hibára lekapcsol-----------
      if (not PLCInp(I_EmOK)) then
        Result := False
      else
        Result := true;
    end;
end;

function TfrmMain.isStartRequested(): boolean;		//PM-25-0030
begin

  if RobotMod then
    case k_seq of
      0:
        begin
            Result := Robot2Inp(RO_StartMeas_1);
            if result then selCnC(1);         
        end;
      1..3: Result := Robot2Inp(RO_StartCalib);
    end
  else if PLCInp(I_StartG1) then begin selCNC(1); Result := true; exit; end
    else  Result := startRequest;
  startRequest := false;
end;

function TfrmMain.isRCalibRequested(): boolean;		//PM-25-0030
begin
  //ToDo: Robottól érdesség calib requested
  result := rCalibRequest;
  rCalibRequest := false;

end;

function TfrmMain.isRoughnessDone(): boolean;		//PM-25-0030
begin
  if (SJ220VanBox.Checked and (k_seq = 0)) then result := roughnessDone
  else result := true;
end;

function TfrmMain.isMeasDone(): boolean;		//PM-25-0030
var
  condition : integer;
begin
  condition := rgMeasUntil.ItemIndex;
  case condition of
    0: result := isRotReachedMax();
    1: result := Mx >= Mx_meresszam;
  end;


end;

procedure TfrmMain.startToWatchRotPozEdge();           //PM-25-0030
begin
  edgeCounter := 0;
  prevRotPosStatus := isRotationInPosition();
end;

function TfrmMain.isRotReachedMin(): boolean;           //PM-25-0030
begin
  Result  := edgeCounter = startEdgeForMeas;
end;

function TfrmMain.isRotReachedMax(): boolean;           //PM-25-0030
var
  maxEdgeCount : integer;
begin
  maxEdgeCount := startEdgeForMeas + numberOfEdgesToMeas;
  if edgeCounter >= maxEdgeCount then
    begin
      result := true;
      edgeCounter := 0;
    end
  else result := false;

end;

procedure TfrmMain.countRotPozEdge(edgeType : string);           //PM-25-0030
var
  currentStatus : boolean;
  maxEdgeCount : integer;
begin
  currentStatus := isRotationInPosition();
  if edgeType = 'DOWN' then
    if prevRotPosStatus and not currentStatus then Inc(edgeCounter);

  if edgeType = 'UP' then
    if not prevRotPosStatus and currentStatus then Inc(edgeCounter);

  prevRotPosStatus := currentStatus;
end;


function TfrmMain.getMeasUntilConditionAsInt():integer;       //PM-25-0030
begin
//Motor pozicio lefutó éléig -> 0
//Fent beállított pontszámig -> 1

  result := rgMeasUntil.ItemIndex;
end;


function TfrmMain.isStopRequested(): boolean;		//PM-25-0030
begin
  if stopRequest or PLCInp(I_StopG) then
    begin
      Result := true;
      stopRequest := false;
    end
  else
    begin
      result := false;
      stopRequest := false;

    end;

end;



function TfrmMain.isCodeOK(): boolean;		//PM-25-0030
begin
  result := DMC_OK;
end;

function TfrmMain.isCodeReadRequested(): Boolean;                        //PM-25-0030
begin
  if RobotMod then result := Robot2Inp(RO_StartDmcRead)
    else
      begin
        result := (codeReadRequest or PLCInp(I_StartCodeRead));
        setCodeReadReqest(false);
      end;

end;


procedure TfrmMain.codeReading();        //PM-25-0030
var
  Mankod: boolean;
begin
  if NewMSeq then
    SRCodeTimer := 0;

  Mankod := Length(edtManCode.Text) > 0;
  if SRCodeTimer > 1 then
    Dec(SRCodeTimer);


  begin

    //Kódolvasás START---------------------------------------------------
    if (SRCodeTimer = 0) then  //olvasó indítás
    begin
      DMCPanel.Color := Zold;
      lblDMC.caption := 'scann';

      StartSR600(nil);                  //kód olvasás start
      DMC_OK := false;
      SRCodeTimer := 30;                //3.0 sec
      DMC := '';
      Assert(NDebug, '>>');
      SetUzenet(' Kódolvasás ' + s, clSkyBlue);
      exit;
    end;
		//---------------------------------------------------Kódolvasás START

    //Ha letelt a kódolvasásra szánt idő és nincs megadva manuális kód---------------------
    if (SRCodeTimer = 1) and (not Mankod) then      //idő letelt nincs kód
    begin                   //nincs kód
      stopCodeReading(nil);
      lblDMC.caption := 'no code';
      DMC := '';
      SetUzenet(' Nincs érvényes kód!', clYellow);
      if not RobotMod then setMseq(3000)
        else
          begin
            setDmcNokToRobot();
            resetDmcOkToRobot();
          end;
      Uzenet_seq := -1;
      Assert(NDebug, '>>');
      exit;
    end;
    //---------------------Ha letelt a kódolvasásra szánt idő és nincs megadva manuális kód

    //Ha volt olvasás, vagy nem de man kód van-------------------------------------------------------
    if (SR600.ReadBufUsed > 3) or ((SRCodeTimer = 2) and Mankod) then     //   edtDMC Test DMC;
    begin
      stopCodeReader(SR600);                //senderDCM beolvasás olvasóból
      messTimer := GetTickCount + 1000;

      if DMC_OK then
        begin
          lblDMC.Caption := DMC;
          SetUzenet(' Érvényes kód!', clYellow);
          Uzenet_seq := -1;
          if RobotMod then
              begin
                setDmcNokToRobot();
                resetDmcOkToRobot();
              end;
        end
      else
        begin
          SetUzenet(' Kódolvasás sikertelen, manuális kód: OK', clYellow);

          DMC := edtManCode.text;
          lblDMC.caption := edtManCode.text;
          DMC_OK := True;
          edtManCode.Text := '';
          Uzenet_seq := -1;
          MessTimer := GetTickCount + 3000; // 2014.01.24.
//          exit;
        end;
      Assert(NDebug, '>>');        //van kód
                        //exit;
    end;
     //-------------------------------------------------------Ha volt olvasás, vagy nem de man kód van


    if DMC_OK then
    begin
      KeziDMC := '';
      edtManCode.Text := '';
      Assert(NDebug, '>>');
               //exit;
    end;
  end;  //Matrix olvaso van


  MessTimer := GetTickCount + 3000;
  if EtalonEll.Checked and DMC_OK then
    case k_seq of
      1:
        if not (DMC = EtalonID.Text) then
        begin
          MSG_DLG('x', '    Hibás etalon DMC:' + DMC, mtError);
          Assert(NDebug, '>>');
          setMseq(0);
          if RobotMod then
              begin
                setDmcNokToRobot();
                resetDmcOkToRobot();
              end;
          exit;
        end;
      2:
        if not (DMC = ValMinID.Text) then
        begin
          MSG_DLG('x', '    Hibás Min. Validáló DMC:' + DMC, mtError);
          Assert(NDebug, '>>');
          setMseq(0);
          if RobotMod then
              begin
                setDmcNokToRobot();
                resetDmcOkToRobot();
              end;
          exit;
        end;
      3:
        if not (DMC = ValMaxID.Text) then
        begin
          MSG_DLG('x', '    Hibás Max. Validáló DMC:' + DMC, mtError);
          Assert(NDebug, '>>');
          setMseq(0);
          if RobotMod then
              begin
                setDmcNokToRobot();
                resetDmcOkToRobot();
              end;
          exit;
        end;
    end;
        //if m_seq = 0 then  exit;
//        MessTimer:=GetTickCount;
//
//        if DMC_OK then m_seq := 3; //DMC OK indulhat  a mérés
//        Assert(NDebug, '>>');

  exit;
end;




procedure TfrmMain.Csucs_Zar();        //PM-25-0030
begin
    PLC_ReSet(O_CsucsNYIT);
    PLC_Set(O_CsucsZAR);
end;

procedure TfrmMain.Csucs_Nyit();        //PM-25-0030
begin
    PLC_reset(O_CsucsZAR);
    PLC_set(O_CsucsNYIT);
end;

procedure TfrmMain.Darab_BE();        //PM-25-0030
begin
    PLC_Reset(O_MdarabKI);
    PLC_set(O_MdarabBE);
end;

procedure TfrmMain.Darab_KI();        //PM-25-0030
begin
    PLC_Reset(O_MdarabBE);
    PLC_set(O_MdarabKI);
end;

procedure TfrmMain.Forgas_START();        //PM-25-0030
begin
    Motor_BE();
end;

procedure TfrmMain.Forgas_STOP();        //PM-25-0030
begin
    Motor_KI();
end;

procedure TfrmMain.StartSJ220();        //PM-25-0030
begin
  roughnessDone := false;

  lblRa.Caption := 'Ra:?';
  lblRq.Caption := 'Rz:?';
  lblRz.Caption := 'RzMax:?';

  SJ220.WriteText('CTSTA'#$0D);
  sleep(20);
  SJStatus := 1;

  lblSJStatus.Caption := SJ220.ReadText; //ok
end;

procedure TfrmMain.SzenzorLazitas_BE(); //PM-25-0030
begin
  PLC_set(O_HSzenzorEl);
end;


procedure TfrmMain.SzenzorLazitas_KI(); //PM-25-0030
begin
  PLC_reset(O_HSzenzorEl);
end;


procedure TfrmMain.Letolas_KI();        //PM-25-0030
begin
  PLC_reset(O_MdarabLE);
end;

procedure TfrmMain.Letolas_BE();    //PM-25-0030
begin
  PLC_Set(O_MdarabLE);
end;

function TfrmMain.ispushDownActive(): boolean;  //PM-25-0030
begin
  result := PLCOut(O_MdarabLE)
end;

procedure TfrmMain.FFBe();        //PM-25-0030
begin
  if FFKikapcsolva then   PLC_Set(O_FF) //FFki  //3
    else  PLC_reSet(O_FF); //FFki  //3

end;

procedure TfrmMain.FFKi();        //PM-25-0030
begin
  PLC_Set(O_FF); //FFki  //3
end;

procedure TfrmMain.Levego_BE();    //PM-25-0030
begin
  PLC_set(O_LevegoBE);
end;

procedure TfrmMain.Levego_KI();         //PM-25-0030
begin
  PLC_reset(O_LevegoBE);
end;

procedure TfrmMain.LedRefresh(state : string);        //PM-25-0030
begin
  LedOFF();
  if state = 'OFF' then exit;

  if state = 'START' then
    begin
      case AktCNC of
        1: begin PLC_set(O_LEDG1); btnStart.Color:= selectedStartBGRND; btnStart.ColorTo:= selectedStartBGRND; end;
//        2: begin PLC_set(O_LEDG2); btnStart_2.Color:= selectedStartBGRND; btnStart_2.ColorTo:= selectedStartBGRND; end;
      end;
      exit;
    end;
  if state ='STOP' then begin PLC_set(O_LedSG); btnStop.Font.Color := selectedStopFontColor; btnStop.Color := selectedStopBGRND; btnStop.ColorTo := selectedStopBGRND; end;

end;

procedure TfrmMain.LedOFF();       //PM-25-0030
begin
    PLC_reset(O_LedG1);
    PLC_reset(O_LedG2);
    PLC_reset(O_LedSG);
    btnStart.Color:= neutralBGRND;
    btnStart.ColorTo := neutralBGRND;
    btnStop.Color := neutralBGRND;
    btnStop.ColorTo := neutralBGRND;

end;





//--------------------------------------------------------I/O olvasás/vezérlés---

//------------------------------------------------------------------------------------------
//-----------------------------------------------------------------EB-0749 Linkee Shaft, LPD
//------------------------------------------------------------------------------------------


procedure TfrmMain.test(value: string);
begin
  if cbDebug.Checked then
    begin
      DebugForm.memoMseq.Lines.Add(value);
      if lblTitle.Caption <> originalTitle  then lblTitle.Caption := originalTitle;
    end
  else  testToTitle(value);
end;

procedure TfrmMain.testToTitle(text: string);
var
  len1, len2: Integer;
begin
  len1 := Length(originalTitle);
  len2 := Length(lblTitle.Caption);
  if (len2 > (len1 + 100)) then
    lblTitle.Caption := originalTitle + '-' + text
  else
    lblTitle.Caption := lblTitle.Caption + '-' + text;

end;

procedure TfrmMain.setReadyToRobot();               //PM-25-0030
begin
  setR2(RI_READY);
end;

procedure TfrmMain.resetReadyToRobot();             //PM-25-0030
begin
  resetR2(RI_READY);
end;

procedure TfrmMain.setBusyToRobot();                //PM-25-0030
begin
  setR2(RI_BUSY);
end;

procedure TfrmMain.resetBusyToRobot();              //PM-25-0030
begin
  resetR2(RI_BUSY);
end;

procedure TfrmMain.setPartPresentToRobot();         //PM-25-0030
begin
  resetR2(RI_WpNotPresent);
end;

procedure TfrmMain.resetPartPresentToRobot();       //PM-25-0030
begin
  setR2(RI_WpNotPresent);
end;

procedure TfrmMain.setCalNeededToRobot();           //PM-25-0030
begin
  setR2(RI_CalNEEDED);
end;

procedure TfrmMain.resetCalNeededToRobot();         //PM-25-0030
begin
  resetR2(RI_CalNEEDED);
end;

procedure TfrmMain.setDmcNokToRobot();              //PM-25-0030
begin
  setR2(RI_DmcNOK);
end;

procedure TfrmMain.resetDmcNokToRobot();            //PM-25-0030
begin
  resetR2(RI_DmcNOK);
end;

procedure TfrmMain.setDmcOkToRobot();              //PM-25-0030
begin
  setR2(RI_DmcOK);
end;

procedure TfrmMain.resetDmcOkToRobot();            //PM-25-0030
begin
  resetR2(RI_DmcOK);
end;

procedure TfrmMain.setWpOkToRobot();                //PM-25-0030
begin
  setR2(RI_WpOK);
  resetR2(RI_WpNOK);
end;

procedure TfrmMain.resetWpOkToRobot();              //PM-25-0030
begin
  resetR2(RI_WpOK);
end;

procedure TfrmMain.rgMeasUntilClick(Sender: TObject);
begin
  VTM_File.WriteInteger('Valtozok', 'MeresKeszHa', rgMeasUntil.ItemIndex);
end;

procedure TfrmMain.setWpNotOkToRobot();             //PM-25-0030
begin
  setR2(RI_WpNOK);
  ResetR2(RI_WpOK);
end;

procedure TfrmMain.resetWpNotOkToRobot();           //PM-25-0030
begin
  ResetR2(RI_WpNOK);
end;

procedure TfrmMain.setCalOkToRobot();               //PM-25-0030
begin
  SetR2(RI_CalOK);
  ResetR2(RI_CalNOK);
end;

procedure TfrmMain.resetCalOkToRobot();             //PM-25-0030
begin
  ResetR2(RI_CalOK);
end;

procedure TfrmMain.setCalNotOkToRobot();            //PM-25-0030
begin
  SetR2(RI_CalNOK);
  ResetR2(RI_CalOK);
end;

procedure TfrmMain.resetCalNotOkToRobot();          //PM-25-0030
begin
  ResetR2(RI_CalNOK);
end;


procedure TfrmMain.resetAllResultsToRobot();          //PM-25-0030
begin
  resetWpOkToRobot();
  resetWpNotOkToRobot();
  resetCalOkToRobot();
//  resetCalNotOkToRobot();
  resetDmcNokToRobot();
  resetDmcOkToRobot();
end;

procedure TfrmMain.clearDMC();                       //PM-25-0030
begin
  DMC := '';
  DMC_OK := false;
  lblDMC.Caption := 'no code';
  SRCodeTimer := 0;
end;

procedure TfrmMain.setCycleType(i: integer);          //PM-25-0030
begin
  case k_seq of
    0:  cycleType := 'Meas';
    1:  cycleType := 'Calib';
    2:  cycleType := 'MinValid';
    3:  cycleType := 'MaxValid';
  end;

  if k_seq = 0 then calibCycle := false
    else calibCycle := true;

end;

function TfrmMain.getJudgement() : string;           //PM-25-0030
begin
  if cycleType = 'Meas' then
    begin
      if MPiros = 0 then result := 'Ok'
        else Result := 'Not Ok';
      exit;
    end;
  if cycleType = 'Calib' then
    begin
      if calResult.calib then Result := 'Ok'
        else Result := 'Not Ok';
      exit;
    end;
  if cycleType = 'MinValid' then
    begin
      if calResult.min then Result := 'Ok'
        else Result := 'Not Ok';
      exit;
    end;
  if cycleType = 'MaxValid' then
    begin
      if calResult.max then Result := 'Ok'
        else Result := 'Not Ok';
      exit;
    end;
end;

procedure TfrmMain.setBackKseq(cycleType: string);           //PM-25-0030
begin
  if cycleType = 'Meas' then begin k_seq := 0; exit; end;
  if cycleType = 'Calib' then begin k_seq := 1; exit; end;
  if cycleType = 'MinValid' then begin k_seq := 2; exit; end;
  if cycleType = 'MaxValid' then begin k_seq := 3; exit; end;
end;

function TfrmMain.isStartableWithoutPart(): boolean;   //PM-25-0030
begin
  Result := not cbForbidStartWithoutWp.Checked;
end;



function TfrmMain.isWpInMachine(): Boolean;      //PM-25-0030
begin
  Result := PLCInp(I_darabUlek);
end;

procedure TfrmMain.resetAllRobotOutputs(); //PM-25-0030
begin
  ROut.RIO := 0;
end;


procedure TfrmMain.FFCheck(stepNr: integer); //PM-25-0030
begin
  if FFKikapcsolva then  begin FFki(); exit; end;

  case stepNr of
    10, 11, 240,3000: FFki();
    else FFbe();
  end;

end;


function TfrmMain.isStepConditionOk(stepNr: integer): Boolean; //PM-25-0030
begin
  if isjumpToNextStep() then begin Result := true; exit; end;

  Result := false;

  if outsWritten then exit;

  case stepNr of
    //Mérés/Kalibrálás lépések:
    10:   begin Result :=  isEmOK() and not isWpInMachine() and isCodeReadRequested();                                  exit; end;
    11:   begin Result :=  isEmOK() and (isWPinPosition() or isStartableWithoutPart()) and isStartRequested() and isCodeOK();                          exit; end;
    20:   begin Result :=  isEmOK();                                                                                    exit; end;
    30:   begin Result :=  isEmOK() and isWpOUT() and isStockOPEN() and isRotationInPosition() and isCodeOK();          exit; end;
    40:   begin Result :=  isEmOK() and isMachineBased() and (isWPinPosition or isStartableWithoutPart());                                            exit; end;
    50:   begin Result :=  isEmOK() and (isWPinPosition or isStartableWithoutPart());                                                               exit; end;
    60:   begin Result :=  isEmOK() and (isWPinPosition or isStartableWithoutPart());                                                               exit; end;
    70:   begin Result :=  isEmOK() and (isWPinPosition or isStartableWithoutPart());                                                               exit; end;
    80:   begin Result :=  isEmOK() and (isWPinPosition or isStartableWithoutPart()) and isStockCLOSED();                                             exit; end;
    90:   begin Result :=  isEmOK() and (isWPinPosition or isStartableWithoutPart()) and isStockCLOSED();                                             exit; end;
    100:  begin Result :=  isEmOK() and isWpIN() and isStockCLOSED();                                                   exit; end;
    110:  begin Result :=  isEmOK() and isWpIN() and isStockCLOSED();                                                   exit; end;
    120:  begin Result :=  isEmOK() and isWpIN() and isStockCLOSED() and isRotReachedMin();                                                   exit; end;
    130:  begin Result :=  isEmOK() and isWpIN() and isStockCLOSED() and isMeasDone();                                  exit; end;
    140:  begin Result :=  isEmOK() and isWpIN() and isStockCLOSED();                                                   exit; end;
    150:  begin Result :=  isEmOK() and isWpIN() and isStockCLOSED();                                                   exit; end;
    160:  begin Result :=  isEmOK() and isWpIN() and isStockCLOSED();                                                   exit; end;
    170:  begin Result :=  isEmOK() and isWpIN() and isStockCLOSED() and isRoughnessDone();                             exit; end;
//    171:  begin Result :=  isEmOK() and isWpOUT() and isStockCLOSED();                                                  exit; end;
    180:  begin Result :=  isEmOK() and isWpOUT() and isStockCLOSED() and isRotationInPosition();                                                  exit; end;
    190:  begin Result :=  isEmOK() and isWpOUT();                                                                      exit; end;
//    200:  begin Result :=  isEmOK();                                                                                      exit; end;
    210:  begin Result :=  isEmOK() and isWpOUT() and isStockOPEN();                                                    exit; end;
    220:  begin Result :=  isEmOK();                                                                                    exit; end;
    230:  begin Result :=  isEmOK();                                                                                    exit; end;
    240:  begin Result :=  isEmOK() and not isWPinPosition();                                                           exit; end;

    //Érdesség kalibrálás lépések:
    2000: begin Result := isEmOK() and isMachineBased() and isWpOUT() and isStockOPEN();                                exit; end;
    2010: begin Result := isEmOK() and not isWpInMachine();                                                                                     exit; end;
    2020: begin Result := isEmOK() and not isWpInMachine();                                                                                     exit; end;
    2030: begin Result := isEmOK() and not isWpInMachine();                                                                                     exit; end;

    //Alapra állás lépések:
    3000: begin Result := isEmOK();                                                                                     exit; end;
    3020: begin Result := isEmOK();                                                                                     exit; end;
    3030: begin Result := isEmOK();                                                                                     exit; end;
    3040: begin Result := isEmOK();                                                                                     exit; end;
    3050: begin Result := isEmOK() and isWpOUT() and isRotationInPosition();                                                                       exit; end;
    3060: begin Result := isEmOK() and isWpOUT() and isRotationInPosition();                                                                   exit; end;
//    3070: begin Result := isEmOK();                                                                                     exit; end;
    3080: begin Result := isEmOK() and isStockOPEN();                                                                                     exit; end;
//    3090: begin Result := isEmOK();                                                                                     exit; end;
//    3100: begin Result := isEmOK() and isRotationInPosition();                                                          exit; end;
    3110: begin Result := isEmOK();                                                                                     exit; end;
  end;

end;

end.
