USE [SafeReport]
GO

/****** Object:  Table [dbo].[Report]    Script Date: 10/23/2025 4:35:05 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[Report](
	[Id] [uniqueidentifier] NOT NULL,
	[Description] [nvarchar](500) NULL,
	[CreatedDate] [datetime] NOT NULL,
	[IncidentId] [int] NOT NULL,
	[IncidentTypeId] [int] NOT NULL,
	[IsDeleted] [bit] NULL,
	[ImagePath] [nvarchar](1000) NULL,
	[Latitude] [float] NULL,
	[Longitude] [float] NULL,
	[Address] [nvarchar](1000) NULL,
	[DescriptionAr] [nvarchar](500) NULL,
	[PhoneNumber] [nvarchar](20) NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[Report] ADD  DEFAULT (newid()) FOR [Id]
GO

ALTER TABLE [dbo].[Report] ADD  DEFAULT (getdate()) FOR [CreatedDate]
GO

ALTER TABLE [dbo].[Report] ADD  DEFAULT ((0)) FOR [IsDeleted]
GO

ALTER TABLE [dbo].[Report]  WITH CHECK ADD  CONSTRAINT [FK_Report_Incident] FOREIGN KEY([IncidentId])
REFERENCES [dbo].[Incident] ([Id])
ON DELETE CASCADE
GO

ALTER TABLE [dbo].[Report] CHECK CONSTRAINT [FK_Report_Incident]
GO


