USE [SolutionJTXRDb]
GO

CREATE TABLE [dbo].[Modules]([Id] [uniqueidentifier] NOT NULL, [Icon] [nvarchar](255) NULL, [Name] [nvarchar](200) NULL, [Remark] [nvarchar](500) NULL, [OrderCode] [int] NULL, [TreePathString] [nvarchar](1000) NULL, [Parent_Id] [uniqueidentifier] NULL, CONSTRAINT [PK_Modules] PRIMARY KEY CLUSTERED ([Id] ASC) ON [PRIMARY]) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Functions]([Id] [uniqueidentifier] NOT NULL, [Name] [nvarchar](200) NULL, CONSTRAINT [PK_Functions] PRIMARY KEY CLUSTERED ([Id] ASC) ON [PRIMARY]) ON [PRIMARY]
GO

CREATE TABLE [dbo].[Roles]([Id] [uniqueidentifier] NOT NULL, [Name] [nvarchar](200) NULL, CONSTRAINT [PK_Roles] PRIMARY KEY CLUSTERED ([Id] ASC) ON [PRIMARY]) ON [PRIMARY]
GO

CREATE TABLE [dbo].[ModuleRoles]([Module_Id] [uniqueidentifier] NOT NULL, [Role_Id] [uniqueidentifier] NOT NULL, CONSTRAINT [PK_ModuleRoles] PRIMARY KEY CLUSTERED ([Module_Id] ASC, [Role_Id] ASC) ON [PRIMARY]) ON [PRIMARY]
GO

CREATE TABLE [dbo].[ModuleFunctions]([Module_Id] [uniqueidentifier] NOT NULL, [Function_Id] [uniqueidentifier] NOT NULL, CONSTRAINT [PK_ModuleFunctions] PRIMARY KEY CLUSTERED ([Module_Id] ASC, [Function_Id] ASC) ON [PRIMARY]) ON [PRIMARY]
GO

CREATE TABLE [dbo].[EntDepartmentInfoes]([Id] [uniqueidentifier] NOT NULL, [DepartmentName] [nvarchar](200) NULL, [DepartmentCode] [nvarchar](100) NULL, [DepartmentFunction] [nvarchar](200) NULL, [Description] [nvarchar](500) NULL, [Remark] [nvarchar](500) NULL, [CreatedTime] [datetime] NULL, [CreatorUserId] [nvarchar](50) NULL, [LastUpdatedTime] [datetime] NULL, [LastUpdatorUserId] [nvarchar](50) NULL, CONSTRAINT [PK_EntDepartmentInfoes] PRIMARY KEY CLUSTERED ([Id] ASC) ON [PRIMARY]) ON [PRIMARY]
GO

CREATE TABLE [dbo].[AgvInfo]([Id] [uniqueidentifier] NOT NULL, [CarNo] [nvarchar](50) NULL, [CarName] [nvarchar](50) NULL, [AreaId] [int] NULL, [ProductLineId] [int] NULL, [SettingSpeed] [float] NULL, [Priority] [int] NULL, [AlarmPowerLevel] [int] NULL, [Remark] [nvarchar](200) NULL, [CreatedTime] [datetime] NOT NULL, [CreatorUserId] [nvarchar](50) NULL, [LastUpdatedTime] [datetime] NULL, [LastUpdatorUserId] [nvarchar](50) NULL, CONSTRAINT [PK_AgvInfo] PRIMARY KEY CLUSTERED ([Id] ASC) ON [PRIMARY]) ON [PRIMARY]
GO

CREATE TABLE [dbo].[BusinessNode]([Id] [uniqueidentifier] NOT NULL, [BusinessName] [nvarchar](50) NOT NULL, [Description] [nvarchar](200) NULL, [CreatedTime] [datetime] NOT NULL, [CreatorUserId] [nvarchar](50) NULL, [LastUpdatedTime] [datetime] NULL, [LastUpdatorUserId] [nvarchar](50) NULL, CONSTRAINT [PK_BusinessNode] PRIMARY KEY CLUSTERED ([Id] ASC) ON [PRIMARY]) ON [PRIMARY]
GO

CREATE TABLE [dbo].[ProductionProcessEquipmentBusinessNodeMap]([Id] [uniqueidentifier] NOT NULL, [BusinessNodeId] [uniqueidentifier] NOT NULL, [EquipmentId] [uniqueidentifier] NOT NULL, [DeviceNodeId] [nvarchar](200) NULL, CONSTRAINT [PK_ProductionProcessEquipmentBusinessNodeMap] PRIMARY KEY CLUSTERED ([Id] ASC) ON [PRIMARY]) ON [PRIMARY]
GO

CREATE TABLE [dbo].[SocketServerInfo]([Id] [uniqueidentifier] NOT NULL, [ServerIp] [nvarchar](100) NULL, [ServerPort] [int] NULL, CONSTRAINT [PK_SocketServerInfo] PRIMARY KEY CLUSTERED ([Id] ASC) ON [PRIMARY]) ON [PRIMARY]
GO
