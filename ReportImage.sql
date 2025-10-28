USE [SafeReport]
GO

/****** Object:  Table [dbo].[ReportImage]    Script Date: 10/28/2025 8:15:46 PM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[ReportImage](
	[Id] [int] IDENTITY(1,1) NOT NULL,
	[ReportId] [uniqueidentifier] NOT NULL,
	[ImagePath] [nvarchar](1000) NOT NULL,
	[CreatedDate] [datetime] NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[Id] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON, OPTIMIZE_FOR_SEQUENTIAL_KEY = OFF) ON [PRIMARY]
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[ReportImage] ADD  DEFAULT (getutcdate()) FOR [CreatedDate]
GO

ALTER TABLE [dbo].[ReportImage]  WITH CHECK ADD  CONSTRAINT [FK_ReportImage_Report] FOREIGN KEY([ReportId])
REFERENCES [dbo].[Report] ([Id])
GO

ALTER TABLE [dbo].[ReportImage] CHECK CONSTRAINT [FK_ReportImage_Report]
GO


