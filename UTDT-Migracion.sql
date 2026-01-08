GO
/****** Object:  Table [dbo].[CAL]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[CAL](
	[USERID] [varchar](8) NOT NULL,
	[ACCOUNTNO] [varchar](20) NOT NULL,
	[ONDATE] [datetime] NULL,
	[ONTIME] [varchar](5) NOT NULL,
	[ENDDATE] [datetime] NULL,
	[ALARMFLAG] [varchar](1) NOT NULL,
	[ALARMTIME] [varchar](5) NOT NULL,
	[ALARMDATE] [datetime] NULL,
	[ACTVCODE] [varchar](3) NULL,
	[RSVP] [varchar](1) NULL,
	[DURATION] [smallint] NULL,
	[RECTYPE] [varchar](1) NOT NULL,
	[ACONFIRM] [varchar](3) NULL,
	[APPTUSER] [varchar](10) NULL,
	[STATUS] [varchar](4) NULL,
	[DIRCODE] [varchar](10) NULL,
	[NUMBER1] [float] NULL,
	[NUMBER2] [float] NULL,
	[COMPANY] [varchar](60) NULL,
	[REF] [varchar](80) NULL,
	[NOTES] [text] NULL,
	[LINKRECID] [varchar](15) NULL,
	[LDOCRECID] [varchar](15) NULL,
	[LOPRECID] [varchar](15) NOT NULL,
	[CREATEBY] [varchar](8) NULL,
	[CREATEON] [datetime] NULL,
	[CREATEAT] [varchar](5) NULL,
	[LASTUSER] [varchar](8) NULL,
	[LASTDATE] [datetime] NULL,
	[LASTTIME] [varchar](5) NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[CONTACT1]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS OFF
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING OFF
GO
CREATE TABLE [dbo].[CONTACT1](
	[ACCOUNTNO] [varchar](20) NOT NULL,
	[COMPANY] [varchar](40) NULL,
	[CONTACT] [varchar](40) NULL,
	[LASTNAME] [varchar](15) NULL,
	[DEPARTMENT] [varchar](35) NULL,
	[TITLE] [varchar](35) NULL,
	[SECR] [varchar](20) NULL,
	[PHONE1] [varchar](25) NOT NULL,
	[PHONE2] [varchar](25) NULL,
	[PHONE3] [varchar](25) NULL,
	[FAX] [varchar](25) NULL,
	[EXT1] [varchar](6) NULL,
	[EXT2] [varchar](6) NULL,
	[EXT3] [varchar](6) NULL,
	[EXT4] [varchar](6) NULL,
	[ADDRESS1] [varchar](40) NULL,
	[ADDRESS2] [varchar](40) NULL,
	[ADDRESS3] [varchar](40) NULL,
	[CITY] [varchar](30) NULL,
	[STATE] [varchar](20) NULL,
	[ZIP] [varchar](10) NOT NULL,
	[COUNTRY] [varchar](20) NULL,
	[DEAR] [varchar](20) NULL,
	[SOURCE] [varchar](20) NULL,
	[KEY1] [varchar](20) NULL,
	[KEY2] [varchar](20) NULL,
	[KEY3] [varchar](20) NULL,
	[KEY4] [varchar](20) NULL,
	[KEY5] [varchar](20) NULL,
	[STATUS] [varchar](3) NULL,
	[NOTES] [text] NULL,
	[MERGECODES] [varchar](20) NULL,
	[CREATEBY] [varchar](8) NULL,
	[CREATEON] [datetime] NULL,
	[CREATEAT] [varchar](5) NULL,
	[OWNER] [varchar](8) NULL,
	[LASTUSER] [varchar](8) NULL,
	[LASTDATE] [datetime] NULL,
	[LASTTIME] [varchar](5) NULL,
	[U_COMPANY] [varchar](40) NOT NULL,
	[U_CONTACT] [varchar](40) NOT NULL,
	[U_LASTNAME] [varchar](15) NOT NULL,
	[U_CITY] [varchar](30) NOT NULL,
	[U_STATE] [varchar](20) NOT NULL,
	[U_COUNTRY] [varchar](20) NOT NULL,
	[U_KEY1] [varchar](20) NOT NULL,
	[U_KEY2] [varchar](20) NOT NULL,
	[U_KEY3] [varchar](20) NOT NULL,
	[U_KEY4] [varchar](20) NOT NULL,
	[U_KEY5] [varchar](20) NOT NULL,
	[RECID] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[CONTACT2]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[CONTACT2](
	[ACCOUNTNO] [varchar](20) NOT NULL,
	[CALLBACKON] [datetime] NULL,
	[CALLBACKAT] [varchar](8) NULL,
	[CALLBKFREQ] [smallint] NULL,
	[LASTCONTON] [datetime] NULL,
	[LASTCONTAT] [varchar](8) NULL,
	[LASTATMPON] [datetime] NULL,
	[LASTATMPAT] [varchar](8) NULL,
	[MEETDATEON] [datetime] NULL,
	[MEETTIMEAT] [varchar](8) NULL,
	[COMMENTS] [varchar](65) NULL,
	[PREVRESULT] [varchar](65) NULL,
	[NEXTACTION] [varchar](65) NULL,
	[ACTIONON] [datetime] NULL,
	[CLOSEDATE] [datetime] NULL,
	[USERDEF01] [varchar](10) NULL,
	[USERDEF03] [varchar](10) NULL,
	[USERDEF10] [varchar](10) NULL,
	[USERDEF07] [varchar](10) NULL,
	[USERDEF08] [varchar](10) NULL,
	[USERDEF02] [varchar](10) NULL,
	[USERDEF09] [varchar](10) NULL,
	[USERDEF06] [varchar](10) NULL,
	[USERDEF04] [varchar](10) NULL,
	[USERDEF05] [varchar](10) NULL,
	[UFNACIM] [datetime] NULL,
	[USEXO] [varchar](10) NULL,
	[UNACIONALI] [varchar](30) NULL,
	[UCARGO] [varchar](50) NULL,
	[UCICLO] [varchar](10) NULL,
	[UUNIVERSID] [varchar](50) NULL,
	[UTELEFONO] [varchar](80) NULL,
	[UPRODUCTO] [varchar](40) NULL,
	[UFECHA1] [datetime] NULL,
	[UFECHA2] [datetime] NULL,
	[USTATUS] [varchar](10) NULL,
	[ULEGAJO] [varchar](10) NULL,
	[URESERVA] [varchar](10) NULL,
	[UINSCRIPTO] [varchar](10) NULL,
	[URESIDENTE] [varchar](10) NULL,
	[UINTERIOR] [varchar](20) NULL,
	[UEXTERIOR] [varchar](20) NULL,
	[UMIGRACION] [varchar](20) NULL,
	[UEDAD] [varchar](10) NULL,
	[UGRADUADO] [varchar](3) NULL,
	[UGRAD_1] [smallint] NULL,
	[UPOSG1] [smallint] NULL,
	[UYEAR_1] [smallint] NULL,
	[UGRAD_2] [smallint] NULL,
	[UYEAR2] [smallint] NULL,
	[UGRAD3] [smallint] NULL,
	[UYEAR3] [smallint] NULL,
	[UGRAD1] [smallint] NULL,
	[UGRAD2] [smallint] NULL,
	[UYEAR1] [varchar](10) NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[CONTGRPS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS OFF
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING OFF
GO
CREATE TABLE [dbo].[CONTGRPS](
	[USERID] [varchar](15) NOT NULL,
	[CODE] [varchar](8) NULL,
	[ACCOUNTNO] [varchar](20) NOT NULL,
	[REF] [varchar](24) NULL,
	[U_CODE] [varchar](8) NOT NULL,
	[RECID] [varchar](15) NOT NULL
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[CONTHIST]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS OFF
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING OFF
GO
CREATE TABLE [dbo].[CONTHIST](
	[USERID] [varchar](8) NOT NULL,
	[ACCOUNTNO] [varchar](20) NOT NULL,
	[SRECTYPE] [varchar](1) NOT NULL,
	[RECTYPE] [varchar](10) NULL,
	[ONDATE] [datetime] NULL,
	[ONTIME] [varchar](5) NULL,
	[ACTVCODE] [varchar](3) NULL,
	[RESULTCODE] [varchar](3) NULL,
	[STATUS] [varchar](2) NULL,
	[DURATION] [varchar](8) NULL
) ON [PRIMARY] 
SET ANSI_PADDING ON
ALTER TABLE [dbo].[CONTHIST] ADD [UNITS] [varchar](20) NULL
SET ANSI_PADDING OFF
ALTER TABLE [dbo].[CONTHIST] ADD [REF] [varchar](80) NULL
ALTER TABLE [dbo].[CONTHIST] ADD [NOTES] [text] NULL
ALTER TABLE [dbo].[CONTHIST] ADD [LINKRECID] [varchar](15) NULL
ALTER TABLE [dbo].[CONTHIST] ADD [LOPRECID] [varchar](15) NOT NULL
ALTER TABLE [dbo].[CONTHIST] ADD [CREATEBY] [varchar](8) NULL
ALTER TABLE [dbo].[CONTHIST] ADD [CREATEON] [datetime] NULL
ALTER TABLE [dbo].[CONTHIST] ADD [CREATEAT] [varchar](5) NULL
ALTER TABLE [dbo].[CONTHIST] ADD [LASTUSER] [varchar](8) NULL
ALTER TABLE [dbo].[CONTHIST] ADD [LASTDATE] [datetime] NULL
ALTER TABLE [dbo].[CONTHIST] ADD [LASTTIME] [varchar](5) NULL
ALTER TABLE [dbo].[CONTHIST] ADD [RECID] [varchar](15) NOT NULL

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[CONTSUPP]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS OFF
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING OFF
GO
CREATE TABLE [dbo].[CONTSUPP](
	[ACCOUNTNO] [varchar](20) NOT NULL,
	[RECTYPE] [varchar](1) NOT NULL,
	[CONTACT] [varchar](30) NULL,
	[TITLE] [varchar](35) NULL,
	[CONTSUPREF] [varchar](35) NULL,
	[DEAR] [varchar](20) NULL,
	[PHONE] [varchar](20) NULL,
	[EXT] [varchar](6) NULL,
	[FAX] [varchar](20) NULL,
	[LINKACCT] [varchar](20) NULL,
	[NOTES] [text] NULL,
	[ADDRESS1] [varchar](40) NULL,
	[ADDRESS2] [varchar](40) NULL,
	[ADDRESS3] [varchar](40) NULL,
	[CITY] [varchar](30) NULL,
	[STATE] [varchar](20) NULL,
	[ZIP] [varchar](10) NULL,
	[COUNTRY] [varchar](20) NULL,
	[MERGECODES] [varchar](20) NULL,
	[STATUS] [varchar](4) NULL,
	[LINKEDDOC] [text] NULL,
	[LASTUSER] [varchar](8) NULL,
	[LASTDATE] [datetime] NULL,
	[LASTTIME] [varchar](5) NULL,
	[U_CONTACT] [varchar](30) NOT NULL,
	[U_CONTSUPREF] [varchar](35) NOT NULL,
	[RECID] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
SET ANSI_PADDING ON
ALTER TABLE [dbo].[CONTSUPP] ADD [U_ADDRESS1] [varchar](40) NOT NULL

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[CONTTLOG]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS OFF
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING OFF
GO
CREATE TABLE [dbo].[CONTTLOG](
	[SYNCSTAMP] [varchar](7) NOT NULL,
	[LOGSTAMP] [varchar](7) NULL,
	[ACTION] [varchar](2) NULL,
	[TABLEID] [varchar](1) NOT NULL,
	[FRECID] [varchar](15) NOT NULL,
	[FIELDNAME] [varchar](10) NOT NULL
) ON [PRIMARY]
SET ANSI_PADDING ON
ALTER TABLE [dbo].[CONTTLOG] ADD [USERID] [varchar](9) NOT NULL

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[CONTUDEF]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[CONTUDEF](
	[DBFNAME] [varchar](8) NOT NULL,
	[FIELD_NAME] [varchar](10) NOT NULL,
	[FIELD_TYPE] [varchar](1) NULL,
	[FIELD_LEN] [smallint] NULL,
	[FIELD_DEC] [smallint] NULL,
	[FIELDDESC] [varchar](25) NULL,
	[FIELDNO] [varchar](3) NULL,
	[FIELD_PICT] [varchar](20) NULL,
	[LOCALLABEL] [varchar](18) NULL,
	[RACCESS] [varchar](8) NULL,
	[WACCESS] [varchar](8) NULL,
	[FLDOPTS] [varchar](8) NULL,
	[STATUS] [varchar](3) NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[FIELDS5]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[FIELDS5](
	[RECTYPE] [varchar](1) NOT NULL,
	[VIEWID] [varchar](15) NOT NULL,
	[FLDPOS] [varchar](3) NOT NULL,
	[FCOL] [varchar](3) NOT NULL,
	[FROW] [varchar](3) NOT NULL,
	[LABEL] [varchar](20) NULL,
	[LABELSIZE] [smallint] NULL,
	[EDITSIZE] [smallint] NULL,
	[USERID] [varchar](8) NULL,
	[NTXNO] [smallint] NULL,
	[FTYPE] [smallint] NULL,
	[FLDNAME] [varchar](10) NULL,
	[EXPR] [text] NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[FILTERS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[FILTERS](
	[RECTYPE] [varchar](1) NOT NULL,
	[USERID] [varchar](8) NOT NULL,
	[NAME] [varchar](40) NOT NULL,
	[QEXPR] [text] NULL,
	[USEREXP] [varchar](254) NULL,
	[SORTORDER] [varchar](2) NULL,
	[TOPLIMIT] [varchar](20) NULL,
	[BOTLIMIT] [varchar](20) NULL,
	[LASTUSER] [varchar](8) NULL,
	[LASTDATE] [datetime] NULL,
	[LASTTIME] [varchar](5) NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[FORMS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[FORMS](
	[RECTYPE] [varchar](4) NOT NULL,
	[USERID] [varchar](16) NOT NULL,
	[FLAGS] [varchar](10) NULL,
	[TEMPLATE] [varchar](80) NULL,
	[FORMDESC] [varchar](40) NOT NULL,
	[APPNAME] [varchar](20) NULL,
	[MACRO] [varchar](50) NULL,
	[LINKEDDOC] [text] NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[FORMSFLD]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[FORMSFLD](
	[FORMNO] [varchar](15) NOT NULL,
	[RECTYPE] [varchar](2) NOT NULL,
	[LABEL] [varchar](10) NOT NULL,
	[FIELD] [varchar](40) NULL,
	[FLAGS] [varchar](10) NULL,
	[EXPR] [text] NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[FORMSQUE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS OFF
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING OFF
GO
CREATE TABLE [dbo].[FORMSQUE](
	[RECTYPE] [varchar](1) NOT NULL,
	[ROUTING] [varchar](1) NOT NULL,
	[FORMNO] [varchar](15) NOT NULL,
	[ACCOUNTNO] [varchar](20) NULL,
	[USERID] [varchar](8) NOT NULL,
	[ONDATE] [datetime] NULL,
	[TRACKNO] [varchar](15) NULL,
	[DIRCODE] [varchar](10) NULL,
	[CREATEBY] [varchar](8) NULL,
	[STATUS] [varchar](1) NULL,
	[PRINTERID] [varchar](60) NULL,
	[PRTYID] [varchar](15) NULL,
	[LASTUSER] [varchar](8) NULL,
	[LASTDATE] [datetime] NULL,
	[LASTTIME] [varchar](5) NULL,
	[RECID] [varchar](15) NOT NULL
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[GMTLOG]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[GMTLOG](
	[SYNCSTAMP] [varchar](7) NOT NULL,
	[LOGSTAMP] [varchar](7) NULL,
	[ACTION] [varchar](2) NULL,
	[TABLEID] [varchar](1) NOT NULL,
	[FRECID] [varchar](15) NOT NULL,
	[FIELDNAME] [varchar](10) NOT NULL,
	[USERID] [varchar](9) NOT NULL
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[GSFILTER]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS OFF
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING OFF
GO
CREATE TABLE [dbo].[GSFILTER](
	[RECTYPE] [varchar](1) NOT NULL,
	[SITERECID] [varchar](15) NOT NULL,
	[ACCOUNTNO] [varchar](20) NOT NULL,
	[DIRCODE] [varchar](10) NOT NULL,
	[FLAGS] [varchar](1) NOT NULL,
	[RECID] [varchar](15) NOT NULL
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[GSLOGS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS OFF
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING OFF
GO
CREATE TABLE [dbo].[GSLOGS](
	[SLRECID] [varchar](15) NOT NULL,
	[RECTYPE] [varchar](1) NOT NULL,
	[LOGTYPE] [varchar](2) NOT NULL,
	[ACCOUNTNO] [varchar](20) NOT NULL,
	[TABLEID] [varchar](1) NOT NULL,
	[FRECID] [varchar](15) NULL,
	[SYNCSTAMP] [varchar](7) NULL,
	[LOGSTAMP] [varchar](7) NOT NULL,
	[FIELDNAME] [varchar](10) NULL,
	[OLDVALUE] [varchar](40) NULL,
	[NEWVALUE] [varchar](40) NULL,
	[USERID] [varchar](9) NULL,
	[PARAMS] [text] NULL,
	[RECID] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[GSSERVER]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS OFF
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING OFF
GO
CREATE TABLE [dbo].[GSSERVER](
	[RECTYPE] [varchar](1) NOT NULL,
	[MACHINEID] [varchar](15) NOT NULL,
	[PROCID] [varchar](15) NOT NULL,
	[PROCTYPE] [varchar](2) NOT NULL,
	[PROCNAME] [varchar](50) NOT NULL,
	[AUTOSTART] [varchar](1) NOT NULL,
	[MAXTASKS] [varchar](2) NULL,
	[SYNCPERIOD] [varchar](63) NULL,
	[OPTIONS] [varchar](20) NULL,
	[PARAMS] [text] NULL,
	[CURRSTATUS] [varchar](4) NULL,
	[RECID] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[GSSITES]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[GSSITES](
	[RECTYPE] [varchar](1) NOT NULL,
	[ACCOUNTNO] [varchar](20) NULL,
	[QPROCESS] [varchar](1) NOT NULL,
	[SYNCTYPE] [varchar](2) NOT NULL,
	[SITETYPE] [varchar](1) NULL,
	[USERID] [varchar](8) NOT NULL,
	[SECRECID] [varchar](18) NOT NULL,
	[SITEID] [varchar](40) NOT NULL,
	[SNAME] [varchar](40) NOT NULL,
	[SPASSWORD] [varchar](30) NULL,
	[CONTCO] [varchar](13) NULL,
	[CALCO] [varchar](13) NULL,
	[CALCO2] [varchar](13) NULL,
	[NEXTSYNC] [varchar](13) NOT NULL,
	[LASTSYNC] [varchar](13) NULL,
	[STARTSYNC] [varchar](13) NULL,
	[NEXTCONTCO] [varchar](13) NULL,
	[NEXTCALCO] [varchar](13) NULL,
	[NXTSCONTCO] [varchar](13) NULL,
	[NXTSCALCO] [varchar](13) NULL,
	[NXTSSEND] [varchar](8) NULL,
	[NXTSCREATE] [varchar](8) NULL,
	[LASTRTRVTS] [varchar](8) NULL,
	[LASTSESS] [varchar](13) NULL,
	[RETRIES] [varchar](5) NULL,
	[OPTIONS] [varchar](30) NULL,
	[OPTIONS2] [varchar](30) NULL,
	[OVERRIDES] [varchar](12) NULL,
	[LASTRESULT] [varchar](4) NOT NULL,
	[LASTRPARAM] [varchar](40) NULL,
	[CURRSTATUS] [varchar](4) NULL,
	[PARAMS] [text] NULL,
	[LOGRECID] [varchar](15) NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[IMPEXP]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[IMPEXP](
	[RECTYPE] [varchar](3) NOT NULL,
	[NUMBER1] [varchar](2) NOT NULL,
	[ENTRYDESC] [varchar](40) NOT NULL,
	[OPTIONS1] [varchar](15) NULL,
	[OPTIONS2] [varchar](10) NULL,
	[PARAMS] [text] NULL,
	[LASTUSER] [varchar](8) NULL,
	[LASTDATE] [datetime] NULL,
	[LASTTIME] [varchar](5) NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[INFOMINE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[INFOMINE](
	[ACCOUNTNO] [varchar](20) NULL,
	[CREATEBY] [varchar](8) NULL,
	[RECTYPE] [varchar](10) NOT NULL,
	[SORTKEY] [varchar](20) NOT NULL,
	[TSECTION] [varchar](100) NULL,
	[TOPIC] [varchar](80) NULL,
	[KEYWORDS] [varchar](80) NULL,
	[OPTIONS] [varchar](10) NULL,
	[OPTIONS1] [varchar](20) NULL,
	[OPTIONS2] [varchar](20) NULL,
	[LINKEDDOC] [text] NULL,
	[NOTES] [text] NULL,
	[USERREAD] [varchar](8) NULL,
	[USERWRITE] [varchar](8) NULL,
	[LASTUSER] [varchar](8) NULL,
	[LASTDATE] [datetime] NULL,
	[LASTTIME] [varchar](5) NULL,
	[U_TSECTION] [varchar](100) NOT NULL,
	[U_TOPIC] [varchar](80) NOT NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[LEADDBFS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS OFF
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING OFF
GO
CREATE TABLE [dbo].[LEADDBFS](
	[FILEDESC] [varchar](40) NOT NULL,
	[FILENAME] [varchar](40) NULL,
	[RECID] [varchar](15) NOT NULL
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[LEADDIST]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[LEADDIST](
	[RECTYPE] [varchar](1) NOT NULL,
	[CATG] [varchar](2) NOT NULL,
	[ACCOUNTNO] [varchar](20) NOT NULL,
	[SORT1] [varchar](25) NULL,
	[SORT2] [varchar](25) NULL,
	[COMPANY] [varchar](40) NULL,
	[GROUPID] [varchar](15) NULL,
	[BDATE] [datetime] NULL,
	[BTIME] [varchar](5) NOT NULL,
	[OPTIONS] [varchar](25) NULL,
	[SENDOPTS] [varchar](30) NULL,
	[RTRVOPTS] [varchar](40) NULL,
	[PREVCO] [varchar](13) NULL,
	[NEXTCO] [varchar](13) NULL,
	[SPASSWORD] [varchar](20) NULL,
	[PARAMS] [text] NULL,
	[U_SORT1] [varchar](25) NOT NULL,
	[U_SORT2] [varchar](25) NOT NULL,
	[U_COMPANY] [varchar](40) NOT NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[LEADFILE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[LEADFILE](
	[RECTYPE] [varchar](1) NOT NULL,
	[SORT] [varchar](20) NOT NULL,
	[SOURCE] [varchar](20) NULL,
	[LEADS] [float] NULL,
	[CLOSED] [float] NULL,
	[SALES] [float] NULL,
	[POTENTIAL] [float] NULL,
	[COST] [float] NULL,
	[FROMDATE] [datetime] NULL,
	[TODATE] [datetime] NULL,
	[CYCLE] [float] NULL,
	[CONTACTED] [float] NULL,
	[ATTEMPTED] [float] NULL,
	[FORGOTTEN] [float] NULL,
	[U_SOURCE] [varchar](20) NOT NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[LOOKUP]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[LOOKUP](
	[FIELDNAME] [varchar](11) NOT NULL,
	[LOOKUPSUPP] [varchar](10) NULL,
	[ENTRY] [varchar](40) NULL,
	[U_ENTRY] [varchar](40) NOT NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[MAILBOX]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[MAILBOX](
	[LINKRECID] [varchar](15) NOT NULL,
	[FLAGS] [varchar](8) NULL,
	[USERID] [varchar](8) NOT NULL,
	[FOLDER] [varchar](20) NOT NULL,
	[FOLDER2] [varchar](20) NOT NULL,
	[ACCOUNTNO] [varchar](20) NOT NULL,
	[CREATEON] [datetime] NULL,
	[MAILSIZE] [varchar](8) NULL,
	[MAILDATE] [datetime] NULL,
	[MAILTIME] [varchar](8) NULL,
	[MAILREF] [varchar](100) NULL,
	[LOPRECID] [varchar](15) NULL,
	[RFC822] [text] NULL,
	[RECID] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[OPMGR]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS OFF
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING OFF
GO
CREATE TABLE [dbo].[OPMGR](
	[OPID] [varchar](15) NOT NULL,
	[RECTYPE] [varchar](3) NOT NULL,
	[ACCOUNTNO] [varchar](20) NOT NULL,
	[USERID] [varchar](8) NOT NULL,
	[FLAGS] [varchar](10) NULL,
	[COMPANY] [varchar](40) NULL,
	[CONTACT] [varchar](40) NULL,
	[NAME] [varchar](50) NULL,
	[STATUS] [varchar](50) NULL,
	[CYCLE] [varchar](50) NULL,
	[STAGE] [varchar](30) NULL,
	[SOURCE] [varchar](30) NULL,
	[F1] [varchar](20) NULL,
	[F2] [varchar](20) NULL
) ON [PRIMARY] 
SET ANSI_PADDING ON
ALTER TABLE [dbo].[OPMGR] ADD [F3] [varchar](20) NULL
ALTER TABLE [dbo].[OPMGR] ADD [STARTDATE] [datetime] NULL
ALTER TABLE [dbo].[OPMGR] ADD [CLOSEDDATE] [datetime] NULL
ALTER TABLE [dbo].[OPMGR] ADD [CLOSEBY] [datetime] NULL
ALTER TABLE [dbo].[OPMGR] ADD [FORAMT] [float] NULL
ALTER TABLE [dbo].[OPMGR] ADD [FORPROB] [smallint] NULL
ALTER TABLE [dbo].[OPMGR] ADD [CLOSEAMT] [float] NULL
ALTER TABLE [dbo].[OPMGR] ADD [NOTES] [text] NULL
SET ANSI_PADDING OFF
ALTER TABLE [dbo].[OPMGR] ADD [U_STAGE] [varchar](30) NOT NULL
ALTER TABLE [dbo].[OPMGR] ADD [RECID] [varchar](15) NOT NULL

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[OPMGRFLD]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS OFF
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING OFF
GO
CREATE TABLE [dbo].[OPMGRFLD](
	[LOPID] [varchar](15) NOT NULL,
	[RECTYPE] [varchar](1) NOT NULL,
	[FNAME] [varchar](40) NULL,
	[FVALUE] [varchar](80) NULL,
	[NOTES] [text] NULL,
	[LINKEDDOC] [text] NULL,
	[U_FNAME] [varchar](40) NOT NULL,
	[RECID] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[PALMSLOG]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[PALMSLOG](
	[SRECIDID] [varchar](15) NOT NULL,
	[ACCOUNTNO] [varchar](20) NOT NULL,
	[GMRECID] [varchar](15) NOT NULL,
	[GTYPE] [varchar](2) NOT NULL,
	[PTYPE] [varchar](1) NOT NULL,
	[PALMID] [varchar](8) NOT NULL,
	[DATA] [text] NULL,
	[ACTION] [text] NULL,
	[GFLAG] [varchar](1) NULL,
	[PFLAG] [varchar](1) NULL,
	[LASTSYNCDT] [datetime] NULL,
	[LASTSYNCTM] [varchar](5) NULL,
	[RECID] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[PALMSSS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[PALMSSS](
	[USERID] [varchar](8) NOT NULL,
	[PUSER] [varchar](192) NOT NULL,
	[SETTINGS] [text] NULL,
	[LASTSYNCDT] [datetime] NULL,
	[RECID] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[PERPHONE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[PERPHONE](
	[RECTYPE] [varchar](1) NOT NULL,
	[USERID] [varchar](8) NOT NULL,
	[STATUS] [varchar](2) NULL,
	[CONTACT] [varchar](30) NULL,
	[PHONE1] [varchar](16) NULL,
	[U_CONTACT] [varchar](30) NOT NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[REPORT32]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[REPORT32](
	[RECTYPE] [varchar](2) NOT NULL,
	[USERID] [varchar](8) NOT NULL,
	[REPDESC] [varchar](60) NOT NULL,
	[LINKEDDOC] [text] NULL,
	[OPT1] [varchar](30) NULL,
	[OPT2] [varchar](30) NULL,
	[OPT3] [varchar](30) NULL,
	[OPT4] [varchar](30) NULL,
	[OPT5] [varchar](30) NULL,
	[OPT6] [varchar](30) NULL,
	[SDBF1] [varchar](8) NULL,
	[SDBF2] [varchar](8) NULL,
	[SDBF3] [varchar](8) NULL,
	[SFIELD1] [varchar](10) NULL,
	[SFIELD2] [varchar](10) NULL,
	[SFIELD3] [varchar](10) NULL,
	[STYPE1] [varchar](1) NULL,
	[STYPE2] [varchar](1) NULL,
	[STYPE3] [varchar](1) NULL,
	[SSTART1] [varchar](20) NULL,
	[SSTART2] [varchar](20) NULL,
	[SSTART3] [varchar](20) NULL,
	[SEND1] [varchar](20) NULL,
	[SEND2] [varchar](20) NULL,
	[SEND3] [varchar](20) NULL,
	[GRPSDBF1] [varchar](8) NULL,
	[GRPSFIELD1] [varchar](10) NULL,
	[GRPSDBF2] [varchar](8) NULL,
	[GRPSFIELD2] [varchar](10) NULL,
	[GRPSDBF3] [varchar](8) NULL,
	[GRPSFIELD3] [varchar](10) NULL,
	[PARAMS] [text] NULL,
	[NOTES] [text] NULL,
	[CURREC] [varchar](1) NULL,
	[LASTUSER] [varchar](8) NULL,
	[LASTDATE] [datetime] NULL,
	[LASTTIME] [varchar](5) NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[RESITEMS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[RESITEMS](
	[NAME] [varchar](8) NOT NULL,
	[CODE] [varchar](10) NULL,
	[RESDESC] [varchar](40) NULL,
	[CUSTODIAN] [varchar](8) NULL,
	[NOTES] [text] NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[SCRIPTSW]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[SCRIPTSW](
	[RECTYPE] [varchar](3) NOT NULL,
	[QUESTNO] [varchar](2) NOT NULL,
	[ANSNO] [varchar](2) NOT NULL,
	[TITLE] [varchar](60) NULL,
	[SAVEHIST] [varchar](1) NULL,
	[USERKEYFLD] [varchar](10) NULL,
	[QUESTION] [text] NULL,
	[FREQANS] [int] NULL,
	[ANSGOTO] [varchar](2) NULL,
	[LASTUSER] [varchar](8) NULL,
	[LASTDATE] [datetime] NULL,
	[LASTTIME] [varchar](5) NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[SPFILES]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[SPFILES](
	[DIRNAME] [varchar](35) NULL,
	[DIRPATH] [varchar](100) NULL,
	[USERID] [varchar](8) NULL,
	[DIRCODE] [varchar](10) NOT NULL,
	[DBPASSWORD] [varchar](36) NULL,
	[DRIVER] [varchar](25) NULL,
	[U_DIRPATH] [varchar](100) NOT NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[SYNCLOCK]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[SYNCLOCK](
	[DATA] [varchar](1) NULL,
	[recid] [varchar](15) NULL
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[SYNCPROC]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[SYNCPROC](
	[RECTYPE] [varchar](1) NOT NULL,
	[MACHINEID] [varchar](15) NOT NULL,
	[PROCESSID] [varchar](15) NOT NULL,
	[PROCNAME] [varchar](40) NULL,
	[SITECODES] [varchar](20) NULL,
	[MAXTASKS] [varchar](2) NULL,
	[OPTIONS] [varchar](10) NULL,
	[SYNCPERIOD] [varchar](63) NULL,
	[PARAMS] [text] NULL,
	[DOWNINFO] [varchar](30) NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[SYNCTASK]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[SYNCTASK](
	[SITEID] [varchar](40) NOT NULL,
	[STATUS] [varchar](40) NULL,
	[LOCKPOS] [int] NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[SYSLOG]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS OFF
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING OFF
GO
CREATE TABLE [dbo].[SYSLOG](
	[RECTYPE] [varchar](1) NOT NULL,
	[PID] [varchar](33) NOT NULL
) ON [PRIMARY] 
SET ANSI_PADDING ON
ALTER TABLE [dbo].[SYSLOG] ADD [SITEID] [varchar](40) NOT NULL
ALTER TABLE [dbo].[SYSLOG] ADD [ONDATE] [datetime] NULL
SET ANSI_PADDING OFF
ALTER TABLE [dbo].[SYSLOG] ADD [ONTIME] [varchar](5) NOT NULL
ALTER TABLE [dbo].[SYSLOG] ADD [RESULTCODE] [varchar](3) NULL
ALTER TABLE [dbo].[SYSLOG] ADD [USERID] [varchar](8) NOT NULL
ALTER TABLE [dbo].[SYSLOG] ADD [REF] [varchar](50) NULL
ALTER TABLE [dbo].[SYSLOG] ADD [PARAMS] [text] NULL
ALTER TABLE [dbo].[SYSLOG] ADD [RECID] [varchar](15) NOT NULL

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[SYSREPS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[SYSREPS](
	[RECTYPE] [varchar](2) NOT NULL,
	[USERID] [varchar](8) NOT NULL,
	[REPDESC] [varchar](60) NOT NULL,
	[LINKEDDOC] [text] NULL,
	[OPT1] [varchar](30) NULL,
	[OPT2] [varchar](30) NULL,
	[OPT3] [varchar](30) NULL,
	[OPT4] [varchar](30) NULL,
	[OPT5] [varchar](30) NULL,
	[OPT6] [varchar](30) NULL,
	[SDBF1] [varchar](8) NULL,
	[SDBF2] [varchar](8) NULL,
	[SDBF3] [varchar](8) NULL,
	[SFIELD1] [varchar](10) NULL,
	[SFIELD2] [varchar](10) NULL,
	[SFIELD3] [varchar](10) NULL,
	[STYPE1] [varchar](1) NULL,
	[STYPE2] [varchar](1) NULL,
	[STYPE3] [varchar](1) NULL,
	[SSTART1] [varchar](20) NULL,
	[SSTART2] [varchar](20) NULL,
	[SSTART3] [varchar](20) NULL,
	[SEND1] [varchar](20) NULL,
	[SEND2] [varchar](20) NULL,
	[SEND3] [varchar](20) NULL,
	[GRPSDBF1] [varchar](8) NULL,
	[GRPSFIELD1] [varchar](10) NULL,
	[GRPSDBF2] [varchar](8) NULL,
	[GRPSFIELD2] [varchar](10) NULL,
	[GRPSDBF3] [varchar](8) NULL,
	[GRPSFIELD3] [varchar](10) NULL,
	[PARAMS] [text] NULL,
	[NOTES] [text] NULL,
	[CURREC] [varchar](1) NULL,
	[LASTUSER] [varchar](8) NULL,
	[LASTDATE] [datetime] NULL,
	[LASTTIME] [varchar](5) NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[TABLEDEF]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[TABLEDEF](
	[TABLEID] [varchar](1) NOT NULL,
	[LABELS] [text] NULL,
	[FIELDS] [text] NULL,
	[UDEFFIELDS] [text] NULL,
	[OPTS] [text] NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[TRACKS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[TRACKS](
	[RECTYPE] [varchar](1) NOT NULL,
	[TRACKNO] [varchar](15) NOT NULL,
	[EVENTNO] [varchar](3) NOT NULL,
	[EVENTTYPE] [varchar](1) NULL,
	[NAME] [varchar](40) NULL,
	[TRIGGERTYP] [varchar](3) NULL,
	[ACTNTYPE] [varchar](3) NULL,
	[NEXTACTN] [smallint] NULL,
	[USERID] [varchar](8) NOT NULL,
	[USERTYPE] [varchar](1) NULL,
	[FIELD] [varchar](20) NULL,
	[ACTVAGE] [smallint] NULL,
	[TOPTION1] [varchar](30) NULL,
	[TOPTION2] [varchar](30) NULL,
	[AOPTION1] [varchar](20) NULL,
	[AOPTION2] [varchar](20) NULL,
	[AOPTION3] [varchar](20) NULL,
	[FILTEREXPR] [text] NULL,
	[CONDEXPR] [text] NULL,
	[UPDTEXPR] [text] NULL,
	[U_NAME] [varchar](40) NOT NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[USERLOG]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[USERLOG](
	[CRC] [varchar](2) NULL,
	[USERID] [varchar](8) NOT NULL,
	[LOGIN] [varchar](14) NOT NULL,
	[LOGOUT] [varchar](14) NULL,
	[INOUT] [smallint] NULL,
	[DUR] [int] NULL,
	[KEYS] [int] NULL,
	[CLICKS] [int] NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
/****** Object:  Table [dbo].[USERS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
SET ANSI_PADDING ON
GO
CREATE TABLE [dbo].[USERS](
	[USERNAME] [varchar](8) NOT NULL,
	[NAME] [varchar](26) NULL,
	[USERGROUP] [varchar](8) NULL,
	[INGROUPS] [varchar](20) NULL,
	[LASTIND] [datetime] NULL,
	[LASTINT] [varchar](5) NULL,
	[LASTOUTD] [datetime] NULL,
	[LASTOUTT] [varchar](5) NULL,
	[SOUNDEFFCT] [varchar](12) NULL,
	[USECURITY] [text] NULL,
	[OPTIONS] [varchar](10) NULL,
	[LASTUSER] [varchar](8) NULL,
	[LASTDATE] [datetime] NULL,
	[LASTTIME] [varchar](5) NULL,
	[U_USERGROUP] [varchar](8) NOT NULL,
	[recid] [varchar](15) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO
SET ANSI_PADDING OFF
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [CAL]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CAL] ON [dbo].[CAL]
(
	[RECTYPE] ASC,
	[USERID] ASC,
	[ONDATE] ASC,
	[ONTIME] ASC,
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [CALALARM]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CALALARM] ON [dbo].[CAL]
(
	[ALARMFLAG] ASC,
	[USERID] ASC,
	[ALARMDATE] ASC,
	[ALARMTIME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [CALCONT]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CALCONT] ON [dbo].[CAL]
(
	[ACCOUNTNO] ASC,
	[RECTYPE] ASC,
	[ONDATE] ASC,
	[ONTIME] ASC,
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [CALDATE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CALDATE] ON [dbo].[CAL]
(
	[USERID] ASC,
	[ONDATE] ASC,
	[ONTIME] ASC,
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [CALPROB]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CALPROB] ON [dbo].[CAL]
(
	[RECTYPE] ASC,
	[USERID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [CALRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [CALRECID] ON [dbo].[CAL]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [CALRLINK]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CALRLINK] ON [dbo].[CAL]
(
	[LOPRECID] ASC,
	[RECTYPE] ASC,
	[ONDATE] ASC,
	[ONTIME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CN1RECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [CN1RECID] ON [dbo].[CONTACT1]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTACC]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTACC] ON [dbo].[CONTACT1]
(
	[ACCOUNTNO] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTCITY]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTCITY] ON [dbo].[CONTACT1]
(
	[U_CITY] ASC,
	[ACCOUNTNO] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTCNTY]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTCNTY] ON [dbo].[CONTACT1]
(
	[U_COUNTRY] ASC,
	[U_STATE] ASC,
	[ACCOUNTNO] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTCOMP]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTCOMP] ON [dbo].[CONTACT1]
(
	[U_COMPANY] ASC,
	[U_CONTACT] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTKEY1]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTKEY1] ON [dbo].[CONTACT1]
(
	[U_KEY1] ASC,
	[ACCOUNTNO] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTKEY2]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTKEY2] ON [dbo].[CONTACT1]
(
	[U_KEY2] ASC,
	[ACCOUNTNO] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTKEY3]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTKEY3] ON [dbo].[CONTACT1]
(
	[U_KEY3] ASC,
	[ACCOUNTNO] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTKEY4]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTKEY4] ON [dbo].[CONTACT1]
(
	[U_KEY4] ASC,
	[ACCOUNTNO] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTKEY5]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTKEY5] ON [dbo].[CONTACT1]
(
	[U_KEY5] ASC,
	[ACCOUNTNO] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTLAST]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTLAST] ON [dbo].[CONTACT1]
(
	[U_LASTNAME] ASC,
	[U_CONTACT] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTNAME]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTNAME] ON [dbo].[CONTACT1]
(
	[U_CONTACT] ASC,
	[U_COMPANY] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTPHON]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTPHON] ON [dbo].[CONTACT1]
(
	[PHONE1] ASC,
	[U_CONTACT] ASC,
	[ACCOUNTNO] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTSTAT]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTSTAT] ON [dbo].[CONTACT1]
(
	[U_STATE] ASC,
	[U_CITY] ASC,
	[ACCOUNTNO] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTZIP]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTZIP] ON [dbo].[CONTACT1]
(
	[ZIP] ASC,
	[ACCOUNTNO] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [CN2RECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [CN2RECID] ON [dbo].[CONTACT2]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [CONTACT2]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTACT2] ON [dbo].[CONTACT2]
(
	[ACCOUNTNO] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [GROUPACC]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GROUPACC] ON [dbo].[CONTGRPS]
(
	[ACCOUNTNO] ASC,
	[USERID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [GROUPNO]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GROUPNO] ON [dbo].[CONTGRPS]
(
	[USERID] ASC,
	[U_CODE] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [GRPRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [GRPRECID] ON [dbo].[CONTGRPS]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CNHRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [CNHRECID] ON [dbo].[CONTHIST]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CNHRLINK]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CNHRLINK] ON [dbo].[CONTHIST]
(
	[LOPRECID] ASC,
	[ONDATE] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTHIST]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTHIST] ON [dbo].[CONTHIST]
(
	[ACCOUNTNO] ASC,
	[ONDATE] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTHUSR]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTHUSR] ON [dbo].[CONTHIST]
(
	[USERID] ASC,
	[SRECTYPE] ASC,
	[ONDATE] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CNSRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [CNSRECID] ON [dbo].[CONTSUPP]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [cntsupaddr]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [cntsupaddr] ON [dbo].[CONTSUPP]
(
	[RECTYPE] ASC,
	[U_ADDRESS1] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTSPFD]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTSPFD] ON [dbo].[CONTSUPP]
(
	[RECTYPE] ASC,
	[U_CONTACT] ASC,
	[U_CONTSUPREF] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CONTSUPP]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTSUPP] ON [dbo].[CONTSUPP]
(
	[ACCOUNTNO] ASC,
	[RECTYPE] ASC,
	[U_CONTACT] ASC,
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CTLFREC]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CTLFREC] ON [dbo].[CONTTLOG]
(
	[FRECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CTLOGDAT]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CTLOGDAT] ON [dbo].[CONTTLOG]
(
	[TABLEID] ASC,
	[SYNCSTAMP] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CTLOGFRECF]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CTLOGFRECF] ON [dbo].[CONTTLOG]
(
	[FRECID] ASC,
	[FIELDNAME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CTLOGTRN]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [CTLOGTRN] ON [dbo].[CONTTLOG]
(
	[TABLEID] ASC,
	[FRECID] ASC,
	[FIELDNAME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [CTLSTAMP]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CTLSTAMP] ON [dbo].[CONTTLOG]
(
	[SYNCSTAMP] ASC,
	[TABLEID] ASC,
	[FIELDNAME] ASC,
	[FRECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [CTLUSER]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CTLUSER] ON [dbo].[CONTTLOG]
(
	[USERID] ASC,
	[TABLEID] ASC,
	[FRECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [CNURECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [CNURECID] ON [dbo].[CONTUDEF]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [CONTUDEF]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [CONTUDEF] ON [dbo].[CONTUDEF]
(
	[DBFNAME] ASC,
	[FIELD_NAME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [FIELDS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [FIELDS] ON [dbo].[FIELDS5]
(
	[RECTYPE] ASC,
	[VIEWID] ASC,
	[FLDPOS] ASC,
	[FCOL] ASC,
	[FROW] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [FLDRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [FLDRECID] ON [dbo].[FIELDS5]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [FILTERS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [FILTERS] ON [dbo].[FILTERS]
(
	[RECTYPE] ASC,
	[USERID] ASC,
	[NAME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [FLTRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [FLTRECID] ON [dbo].[FILTERS]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [FORMS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [FORMS] ON [dbo].[FORMS]
(
	[RECTYPE] ASC,
	[USERID] ASC,
	[FORMDESC] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [FRMRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [FRMRECID] ON [dbo].[FORMS]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [FFMRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [FFMRECID] ON [dbo].[FORMSFLD]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [FORMSFLD]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [FORMSFLD] ON [dbo].[FORMSFLD]
(
	[FORMNO] ASC,
	[RECTYPE] ASC,
	[LABEL] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [FQDATE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [FQDATE] ON [dbo].[FORMSQUE]
(
	[RECTYPE] ASC,
	[ONDATE] ASC,
	[FORMNO] ASC,
	[ROUTING] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [FQFORMNO]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [FQFORMNO] ON [dbo].[FORMSQUE]
(
	[FORMNO] ASC,
	[RECTYPE] ASC,
	[ONDATE] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [FQRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [FQRECID] ON [dbo].[FORMSQUE]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [FQUSERID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [FQUSERID] ON [dbo].[FORMSQUE]
(
	[USERID] ASC,
	[RECTYPE] ASC,
	[ONDATE] ASC,
	[ROUTING] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [GTLFREC]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GTLFREC] ON [dbo].[GMTLOG]
(
	[FRECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [GTLOGDAT]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GTLOGDAT] ON [dbo].[GMTLOG]
(
	[TABLEID] ASC,
	[SYNCSTAMP] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [GTLOGFRECF]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GTLOGFRECF] ON [dbo].[GMTLOG]
(
	[FRECID] ASC,
	[FIELDNAME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [GTLOGTRN]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [GTLOGTRN] ON [dbo].[GMTLOG]
(
	[TABLEID] ASC,
	[FRECID] ASC,
	[FIELDNAME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [GTLSTAMP]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GTLSTAMP] ON [dbo].[GMTLOG]
(
	[SYNCSTAMP] ASC,
	[TABLEID] ASC,
	[FIELDNAME] ASC,
	[FRECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [GTLUSER]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GTLUSER] ON [dbo].[GMTLOG]
(
	[USERID] ASC,
	[TABLEID] ASC,
	[FRECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [GSFACCNO]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GSFACCNO] ON [dbo].[GSFILTER]
(
	[SITERECID] ASC,
	[RECTYPE] ASC,
	[DIRCODE] ASC,
	[ACCOUNTNO] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [GSFFLAGS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GSFFLAGS] ON [dbo].[GSFILTER]
(
	[SITERECID] ASC,
	[RECTYPE] ASC,
	[FLAGS] ASC,
	[DIRCODE] ASC,
	[ACCOUNTNO] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [GSFRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [GSFRECID] ON [dbo].[GSFILTER]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [GSLACCNO]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GSLACCNO] ON [dbo].[GSLOGS]
(
	[SLRECID] ASC,
	[RECTYPE] ASC,
	[LOGTYPE] ASC,
	[ACCOUNTNO] ASC,
	[TABLEID] ASC,
	[LOGSTAMP] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [GSLOG]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GSLOG] ON [dbo].[GSLOGS]
(
	[SLRECID] ASC,
	[RECTYPE] ASC,
	[LOGTYPE] ASC,
	[TABLEID] ASC,
	[ACCOUNTNO] ASC,
	[LOGSTAMP] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [GSLRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [GSLRECID] ON [dbo].[GSLOGS]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [GSVID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GSVID] ON [dbo].[GSSERVER]
(
	[RECTYPE] ASC,
	[MACHINEID] ASC,
	[PROCID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [GSVRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [GSVRECID] ON [dbo].[GSSERVER]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [GSVSTART]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GSVSTART] ON [dbo].[GSSERVER]
(
	[RECTYPE] ASC,
	[MACHINEID] ASC,
	[AUTOSTART] ASC,
	[PROCID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [GSVSTYPE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GSVSTYPE] ON [dbo].[GSSERVER]
(
	[RECTYPE] ASC,
	[MACHINEID] ASC,
	[PROCTYPE] ASC,
	[PROCNAME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [GSVTYPE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GSVTYPE] ON [dbo].[GSSERVER]
(
	[RECTYPE] ASC,
	[PROCTYPE] ASC,
	[PROCNAME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [GSSEC]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GSSEC] ON [dbo].[GSSITES]
(
	[SECRECID] ASC,
	[RECTYPE] ASC,
	[SYNCTYPE] ASC,
	[SITEID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [GSSID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GSSID] ON [dbo].[GSSITES]
(
	[RECTYPE] ASC,
	[SITEID] ASC,
	[SNAME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [GSSPROF]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GSSPROF] ON [dbo].[GSSITES]
(
	[RECTYPE] ASC,
	[USERID] ASC,
	[SITEID] ASC,
	[SNAME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [GSSQ]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GSSQ] ON [dbo].[GSSITES]
(
	[RECTYPE] ASC,
	[QPROCESS] ASC,
	[NEXTSYNC] ASC,
	[SYNCTYPE] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [GSSRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [GSSRECID] ON [dbo].[GSSITES]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [GSSRES]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [GSSRES] ON [dbo].[GSSITES]
(
	[RECTYPE] ASC,
	[SYNCTYPE] ASC,
	[LASTRESULT] ASC,
	[SITEID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [IMPEXP]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [IMPEXP] ON [dbo].[IMPEXP]
(
	[RECTYPE] ASC,
	[NUMBER1] ASC,
	[ENTRYDESC] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [IMPRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [IMPRECID] ON [dbo].[IMPEXP]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [INFOMINE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [INFOMINE] ON [dbo].[INFOMINE]
(
	[RECTYPE] ASC,
	[U_TSECTION] ASC,
	[U_TOPIC] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [INFOSORT]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [INFOSORT] ON [dbo].[INFOMINE]
(
	[SORTKEY] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [INFOTRAN]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [INFOTRAN] ON [dbo].[INFOMINE]
(
	[RECTYPE] ASC,
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [INFRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [INFRECID] ON [dbo].[INFOMINE]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [LDDESC]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [LDDESC] ON [dbo].[LEADDBFS]
(
	[FILEDESC] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [LDRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [LDRECID] ON [dbo].[LEADDBFS]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [LRACCNO]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [LRACCNO] ON [dbo].[LEADDIST]
(
	[RECTYPE] ASC,
	[CATG] ASC,
	[ACCOUNTNO] ASC,
	[BDATE] ASC,
	[BTIME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [LRRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [LRRECID] ON [dbo].[LEADDIST]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [LRSORT]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [LRSORT] ON [dbo].[LEADDIST]
(
	[CATG] ASC,
	[RECTYPE] ASC,
	[U_SORT1] ASC,
	[U_SORT2] ASC,
	[U_COMPANY] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [LFRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [LFRECID] ON [dbo].[LEADFILE]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [LFSORT]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [LFSORT] ON [dbo].[LEADFILE]
(
	[RECTYPE] ASC,
	[SORT] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [LFSOURCE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [LFSOURCE] ON [dbo].[LEADFILE]
(
	[RECTYPE] ASC,
	[U_SOURCE] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [LKURECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [LKURECID] ON [dbo].[LOOKUP]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [LOOKUP]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [LOOKUP] ON [dbo].[LOOKUP]
(
	[FIELDNAME] ASC,
	[U_ENTRY] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [fold]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [fold] ON [dbo].[MAILBOX]
(
	[FOLDER] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [fold2]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [fold2] ON [dbo].[MAILBOX]
(
	[FOLDER2] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [MBOXACCNO]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [MBOXACCNO] ON [dbo].[MAILBOX]
(
	[ACCOUNTNO] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [MBOXLINK]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [MBOXLINK] ON [dbo].[MAILBOX]
(
	[LINKRECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [MBOXUSER]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [MBOXUSER] ON [dbo].[MAILBOX]
(
	[USERID] ASC,
	[FOLDER] ASC,
	[FOLDER2] ASC,
	[MAILDATE] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [MBXRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [MBXRECID] ON [dbo].[MAILBOX]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [mdate]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [mdate] ON [dbo].[MAILBOX]
(
	[MAILDATE] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [uid]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [uid] ON [dbo].[MAILBOX]
(
	[USERID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90) ON [PRIMARY]
GO
/****** Object:  Index [OPACCNO]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [OPACCNO] ON [dbo].[OPMGR]
(
	[ACCOUNTNO] ASC,
	[RECTYPE] ASC,
	[OPID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [OPID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [OPID] ON [dbo].[OPMGR]
(
	[OPID] ASC,
	[RECTYPE] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [OPMGR]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [OPMGR] ON [dbo].[OPMGR]
(
	[RECTYPE] ASC,
	[USERID] ASC,
	[U_STAGE] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [OPMGRSTG]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [OPMGRSTG] ON [dbo].[OPMGR]
(
	[RECTYPE] ASC,
	[U_STAGE] ASC,
	[USERID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [OPRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [OPRECID] ON [dbo].[OPMGR]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [OPUSER]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [OPUSER] ON [dbo].[OPMGR]
(
	[USERID] ASC,
	[RECTYPE] ASC,
	[U_STAGE] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [OFRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [OFRECID] ON [dbo].[OPMGRFLD]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [OPFLD]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [OPFLD] ON [dbo].[OPMGRFLD]
(
	[LOPID] ASC,
	[RECTYPE] ASC,
	[U_FNAME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [PLACCNO]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [PLACCNO] ON [dbo].[PALMSLOG]
(
	[SRECIDID] ASC,
	[ACCOUNTNO] ASC,
	[GTYPE] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [PLGMREC]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [PLGMREC] ON [dbo].[PALMSLOG]
(
	[SRECIDID] ASC,
	[GMRECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [PLGYPTE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [PLGYPTE] ON [dbo].[PALMSLOG]
(
	[SRECIDID] ASC,
	[GTYPE] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [PLPTYPE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [PLPTYPE] ON [dbo].[PALMSLOG]
(
	[SRECIDID] ASC,
	[PTYPE] ASC,
	[PALMID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [PLRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [PLRECID] ON [dbo].[PALMSLOG]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [PSRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [PSRECID] ON [dbo].[PALMSSS]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [PSUSER]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [PSUSER] ON [dbo].[PALMSSS]
(
	[USERID] ASC,
	[PUSER] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [PERPHONE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [PERPHONE] ON [dbo].[PERPHONE]
(
	[RECTYPE] ASC,
	[USERID] ASC,
	[U_CONTACT] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [PPHRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [PPHRECID] ON [dbo].[PERPHONE]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [REPORT32]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [REPORT32] ON [dbo].[REPORT32]
(
	[RECTYPE] ASC,
	[USERID] ASC,
	[REPDESC] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [REPRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [REPRECID] ON [dbo].[REPORT32]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [RESITEMS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [RESITEMS] ON [dbo].[RESITEMS]
(
	[NAME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [RSCRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [RSCRECID] ON [dbo].[RESITEMS]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [SCRIPTSW]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [SCRIPTSW] ON [dbo].[SCRIPTSW]
(
	[RECTYPE] ASC,
	[QUESTNO] ASC,
	[ANSNO] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [SCRPCODE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [SCRPCODE] ON [dbo].[SCRIPTSW]
(
	[RECTYPE] ASC,
	[ANSNO] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [SRTRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [SRTRECID] ON [dbo].[SCRIPTSW]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [SFLCODE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [SFLCODE] ON [dbo].[SPFILES]
(
	[DIRCODE] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [SFLRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [SFLRECID] ON [dbo].[SPFILES]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [SPFILES]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [SPFILES] ON [dbo].[SPFILES]
(
	[U_DIRPATH] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [SPMACHID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [SPMACHID] ON [dbo].[SYNCPROC]
(
	[RECTYPE] ASC,
	[MACHINEID] ASC,
	[PROCESSID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [SPRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [SPRECID] ON [dbo].[SYNCPROC]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, FILLFACTOR = 90) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [STID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [STID] ON [dbo].[SYNCTASK]
(
	[SITEID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [STLPOS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [STLPOS] ON [dbo].[SYNCTASK]
(
	[LOCKPOS] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [STRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [STRECID] ON [dbo].[SYNCTASK]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SYSDATE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [SYSDATE] ON [dbo].[SYSLOG]
(
	[RECTYPE] ASC,
	[ONDATE] ASC,
	[ONTIME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SYSPID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [SYSPID] ON [dbo].[SYSLOG]
(
	[RECTYPE] ASC,
	[PID] ASC,
	[ONDATE] ASC,
	[ONTIME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
/****** Object:  Index [SYSRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [SYSRECID] ON [dbo].[SYSLOG]
(
	[RECID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [SYSSITEID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [SYSSITEID] ON [dbo].[SYSLOG]
(
	[RECTYPE] ASC,
	[USERID] ASC,
	[SITEID] ASC,
	[ONDATE] ASC,
	[ONTIME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [SREPRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [SREPRECID] ON [dbo].[SYSREPS]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [SYSREPS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [SYSREPS] ON [dbo].[SYSREPS]
(
	[RECTYPE] ASC,
	[USERID] ASC,
	[REPDESC] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [TABLEDEF]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [TABLEDEF] ON [dbo].[TABLEDEF]
(
	[TABLEID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [TDRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [TDRECID] ON [dbo].[TABLEDEF]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [TRACKS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [TRACKS] ON [dbo].[TRACKS]
(
	[RECTYPE] ASC,
	[TRACKNO] ASC,
	[EVENTNO] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [TRKCODE]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [TRKCODE] ON [dbo].[TRACKS]
(
	[RECTYPE] ASC,
	[EVENTNO] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [TRKRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [TRKRECID] ON [dbo].[TRACKS]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [TRKUSER]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [TRKUSER] ON [dbo].[TRACKS]
(
	[RECTYPE] ASC,
	[USERID] ASC,
	[U_NAME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [ULGRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [ULGRECID] ON [dbo].[USERLOG]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [USERLOG]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [USERLOG] ON [dbo].[USERLOG]
(
	[USERID] ASC,
	[LOGIN] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [USERGRUP]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [USERGRUP] ON [dbo].[USERS]
(
	[U_USERGROUP] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [USERS]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE NONCLUSTERED INDEX [USERS] ON [dbo].[USERS]
(
	[USERNAME] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
SET ANSI_PADDING ON

GO
/****** Object:  Index [USRRECID]    Script Date: 07/12/2015 05:53:10 p.m. ******/
CREATE UNIQUE NONCLUSTERED INDEX [USRRECID] ON [dbo].[USERS]
(
	[recid] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, DROP_EXISTING = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
GO
ALTER TABLE [dbo].[CONTACT2] ADD  DEFAULT ((0)) FOR [UGRAD_1]
GO
ALTER TABLE [dbo].[CONTACT2] ADD  DEFAULT ((0)) FOR [UPOSG1]
GO
ALTER TABLE [dbo].[CONTACT2] ADD  DEFAULT ((0)) FOR [UYEAR_1]
GO
ALTER TABLE [dbo].[CONTACT2] ADD  DEFAULT ((0)) FOR [UGRAD_2]
GO
ALTER TABLE [dbo].[CONTACT2] ADD  DEFAULT ((0)) FOR [UYEAR2]
GO
ALTER TABLE [dbo].[CONTACT2] ADD  DEFAULT ((0)) FOR [UGRAD3]
GO
ALTER TABLE [dbo].[CONTACT2] ADD  DEFAULT ((0)) FOR [UYEAR3]
GO
ALTER TABLE [dbo].[CONTACT2] ADD  DEFAULT ((0)) FOR [UGRAD1]
GO
ALTER TABLE [dbo].[CONTACT2] ADD  DEFAULT ((0)) FOR [UGRAD2]
GO

/************************************************************************INSERTS*****************************************************/
insert into UTDTNEW.dbo.CONTACT1 
select * from CONTACT1 where year(lastdate) > 2010

insert into UTDTNEW.dbo.CONTACT2 
select * from CONTACT2 where accountno in (select ACCOUNTNO from CONTACT1 where year(lastdate) > 2010)

insert into UTDTNEW.dbo.CAL 
select * from CAL where ACCOUNTNO in (select ACCOUNTNO from CONTACT1 where year(lastdate) > 2010)

insert into UTDTNEW.dbo.CONthist
select * from CONTHIST where accountno in (select ACCOUNTNO from CONTACT1 where year(lastdate) > 2010)

insert into UTDTNEW.dbo.CONTSUPP
select * from CONTSUPP where accountno in (select ACCOUNTNO from CONTACT1 where year(lastdate) > 2010)

insert into UTDTNEW.dbo.MAILBOX
select * from MAILBOX where accountno in (select ACCOUNTNO from CONTACT1 where year(lastdate) > 2010)

/*Ahora las generales */
 insert into UTDTNEW.dbo.CONTGRPS select * from CONTGRPS
 --insert into UTDTNEW.dbo.CONTTLOG select * from CONTTLOG
 insert into UTDTNEW.dbo.CONTUDEF select * from CONTUDEF
 insert into UTDTNEW.dbo.FIELDS5 select * from FIELDS5
 insert into UTDTNEW.dbo.FILTERS select * from FILTERS
 insert into UTDTNEW.dbo.FORMS select * from FORMS
 insert into UTDTNEW.dbo.FORMSFLD select * from FORMSFLD
 insert into UTDTNEW.dbo.FORMSQUE select * from FORMSQUE
 --insert into UTDTNEW.dbo.GMTLOG select * from GMTLOG
 insert into UTDTNEW.dbo.GSFILTER select * from GSFILTER
 --insert into UTDTNEW.dbo.GSLOGS select * from GSLOGS
 insert into UTDTNEW.dbo.GSSERVER select * from GSSERVER
 insert into UTDTNEW.dbo.GSSITES select * from GSSITES
 insert into UTDTNEW.dbo.IMPEXP select * from IMPEXP
 insert into UTDTNEW.dbo.INFOMINE select * from INFOMINE
 insert into UTDTNEW.dbo.LEADDBFS select * from LEADDBFS
 insert into UTDTNEW.dbo.LEADDIST select * from LEADDIST
 insert into UTDTNEW.dbo.LEADFILE select * from LEADFILE
 insert into UTDTNEW.dbo.LOOKUP select * from LOOKUP
 --insert into UTDTNEW.dbo.MAILBOX select * from MAILBOX
 insert into UTDTNEW.dbo.OPMGRFLD select * from OPMGRFLD
 insert into UTDTNEW.dbo.PALMSLOG select * from PALMSLOG
 insert into UTDTNEW.dbo.PALMSSS select * from PALMSSS
 insert into UTDTNEW.dbo.PERPHONE select * from PERPHONE
 insert into UTDTNEW.dbo.REPORT32 select * from REPORT32
 insert into UTDTNEW.dbo.RESITEMS select * from RESITEMS
 insert into UTDTNEW.dbo.SCRIPTSW select * from SCRIPTSW
 insert into UTDTNEW.dbo.SPFILES select * from SPFILES
 insert into UTDTNEW.dbo.SYNCLOCK select * from SYNCLOCK
 insert into UTDTNEW.dbo.SYNCPROC select * from SYNCPROC
 insert into UTDTNEW.dbo.SYNCTASK select * from SYNCTASK
 insert into UTDTNEW.dbo.SYSREPS select * from SYSREPS
 insert into UTDTNEW.dbo.TABLEDEF select * from TABLEDEF
 insert into UTDTNEW.dbo.TRACKS select * from TRACKS
 --insert into UTDTNEW.dbo.USERLOG select * from USERLOG
 insert into UTDTNEW.dbo.USERS select * from USERS
 --insert into UTDTNEW.dbo.CONTHIST select * from CONTHIST
 insert into UTDTNEW.dbo.OPMGR select * from OPMGR
 --insert into UTDTNEW.dbo.SYSLOG select * from SYSLOG


EXEC sp_detach_db @dbname = 'UTDTNEW';
EXEC sp_attach_single_file_db @dbname = 'UTDTNEW', 
    @physname = 
N'C:\Program Files\Microsoft SQL Server\MSSQL11.MSSQLSERVER\MSSQL\DATA\UTDTNEW.mdf';
