USE [SafeReport]
GO

/****** Object:  Table [dbo].[IncidentType]    Script Date: 10/22/2025 7:53:31 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[IncidentType](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[NameEn] [nvarchar](100) NOT NULL,
	[NameAr] [nvarchar](100) NOT NULL,
	[DescriptionEn] [nvarchar](500) NULL,
	[DescriptionAr] [nvarchar](500) NULL,
	[Creationdate] [datetime] NOT NULL,
	[IsDeleted] [bit] NULL,
	[IncidentId] [int] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[IncidentType] ADD  DEFAULT (getdate()) FOR [Creationdate]
GO

ALTER TABLE [dbo].[IncidentType] ADD  DEFAULT ((0)) FOR [IsDeleted]
GO

ALTER TABLE [dbo].[IncidentType]  WITH CHECK ADD  CONSTRAINT [FK_IncidentTypet_Incident] FOREIGN KEY([IncidentId])
REFERENCES [dbo].[Incident] ([Id])
ON DELETE CASCADE
GO

ALTER TABLE [dbo].[IncidentType] CHECK CONSTRAINT [FK_IncidentTypet_Incident]
GO


