------------------------------------------------------------
-- SafeReport Seed Data Script
-- Description: Inserts sample data for Incidents and Incident Types
-- Author: Sara Nashaat
-- Date: 2025-10-22
------------------------------------------------------------

USE [SafeReport];
GO

------------------------------------------------------------
--  Insert Data into [Incident] Table
------------------------------------------------------------


INSERT INTO [dbo].[Incident] (
    [NameEn],
    [NameAr],
    [DescriptionEn],
    [DescriptionAr],
    [Creationdate],
    [IsDeleted]
)
VALUES
( N'Fire Incident', N'Õ«œÀ Õ—Ìﬁ', N'Fire emergency in a building', N'Õ—Ìﬁ ›Ì „»‰Ï', '2025-10-22T08:40:45.260', 0),
( N'Violation Incident', N'„Œ«·›…', N'Violation of safety rules', N'„Œ«·›… ·ﬁÊ«⁄œ «·”·«„…', '2025-10-22T08:40:45.260', 0),
( N'Other Incident', N'√Œ—Ï', N'Other kind of incident', N'‰Ê⁄ ¬Œ— „‰ «·ÕÊ«œÀ', '2025-10-22T08:40:45.260', 0);




------------------------------------------------------------
--  Insert Data into [IncidentType] Table
------------------------------------------------------------


INSERT INTO [dbo].[IncidentType] (
    [NameEn],
    [NameAr],
    [DescriptionEn],
    [DescriptionAr],
    [Creationdate],
    [IsDeleted],
    [IncidentId]
)
VALUES
( N'Forest Fire', N'Õ—Ìﬁ €«»« ', NULL, NULL, '2025-10-22T11:45:09.010', 0, 1),
( N'Building Fire', N'Õ—Ìﬁ „»‰Ï', NULL, NULL, '2025-10-22T11:45:09.010', 0, 1),
( N'Traffic Violation', N'„Œ«·›… „—Ê—', NULL, NULL, '2025-10-22T11:45:09.010', 0, 2),
( N'Workplace Violation', N'„Œ«·›… ›Ì „ﬂ«‰ «·⁄„·', NULL, NULL, '2025-10-22T11:45:09.010', 0, 2),
( N'Environmental Issue', N'„‘ﬂ·… »Ì∆Ì…', NULL, NULL, '2025-10-22T11:45:09.010', 0, 3),
( N'Other Minor Incident', N'Õ«œÀ »”Ìÿ ¬Œ—', NULL, NULL, '2025-10-22T11:45:09.010', 0, 3);

------------------------------------------------------------
-- Insert Data into [Report] Table
------------------------------------------------------------
INSERT INTO [dbo].[Report] (
    [Description],
    [CreatedDate],
    [IncidentId],
    [IncidentTypeId],
    [IsDeleted],
    [ImagePath],
    [Latitude],
    [Longitude],
    [Address],
    [DescriptionAr],
    [PhoneNumber]
)
VALUES
( N'Office building fire', '2025-10-21T08:52:42.723', 1, 2, 0, N'images/39a0f53a-04ec-430b-8021-d43b8c270431.png', 30.044412, 31.235731, N'El Tahrir Square, Qasr Al Doubara, Bab al Luq, Cairo, 11519, Egypt', N'Õ—Ìﬁ ›Ì „»‰Ï ≈œ«—Ì', N'+201000000000'),
( N'Forest fire near highway', '2025-10-22T15:15:13.240', 1, 1, 0, N'images/39a0f53a-04ec-430b-8021-d43b8c270431.png', 30.044412, 31.235731, N'El Tahrir Square, Qasr Al Doubara, Bab al Luq, Cairo, 11519, Egypt', N'Õ—Ìﬁ €«»«  »«·ﬁ—» „‰ «·ÿ—Ìﬁ «·”—Ì⁄', N'+201000000000'),
( N'Forest fire near highway', '2025-10-22T15:38:27.653', 1, 1, 0, N'images/39a0f53a-04ec-430b-8021-d43b8c270431.png', 30.044412, 31.235731, N'El Tahrir Square, Qasr Al Doubara, Bab al Luq, Cairo, 11519, Egypt', N'Õ—Ìﬁ €«»«  »«·ﬁ—» „‰ «·ÿ—Ìﬁ «·”—Ì⁄', N'+201000000000'),
( N'Forest fire near highway', '2025-10-22T15:49:11.903', 1, 1, 0, N'images/39a0f53a-04ec-430b-8021-d43b8c270431.png', 30.044412, 31.235731, N'El Tahrir Square, Qasr Al Doubara, Bab al Luq, Cairo, 11519, Egypt', N'Õ—Ìﬁ €«»«  »«·ﬁ—» „‰ «·ÿ—Ìﬁ «·”—Ì⁄', N'+201000000000'),
( N'Forest fire near highway', '2025-10-22T15:50:02.003', 1, 1, 0, N'images/39a0f53a-04ec-430b-8021-d43b8c270431.png', 30.044412, 31.235731, N'El Tahrir Square, Qasr Al Doubara, Bab al Luq, Cairo, 11519, Egypt', N'Õ—Ìﬁ €«»«  »«·ﬁ—» „‰ «·ÿ—Ìﬁ «·”—Ì⁄', N'+201000000000'),
( N'Forest fire near highway', '2025-10-22T15:50:22.630', 1, 1, 0, N'images/39a0f53a-04ec-430b-8021-d43b8c270431.png', 30.044412, 31.235731, N'El Tahrir Square, Qasr Al Doubara, Bab al Luq, Cairo, 11519, Egypt', N'Õ—Ìﬁ €«»«  »«·ﬁ—» „‰ «·ÿ—Ìﬁ «·”—Ì⁄', N'+201000000000'),
( N'Forest fire near highway', '2025-10-22T16:01:25.620', 1, 1, 0, N'images/39a0f53a-04ec-430b-8021-d43b8c270431.png', 30.044412, 31.235731, N'El Tahrir Square, Qasr Al Doubara, Bab al Luq, Cairo, 11519, Egypt', N'Õ—Ìﬁ €«»«  »«·ﬁ—» „‰ «·ÿ—Ìﬁ «·”—Ì⁄', N'+201000000000'),
( N'Forest fire near highway', '2025-10-22T16:05:57.400', 1, 1, 0, N'images/39a0f53a-04ec-430b-8021-d43b8c270431.png', 30.044412, 31.235731, N'El Tahrir Square, Qasr Al Doubara, Bab al Luq, Cairo, 11519, Egypt', N'Õ—Ìﬁ €«»«  »«·ﬁ—» „‰ «·ÿ—Ìﬁ «·”—Ì⁄', N'+201000000000'),
( N'Forest fire near highway', '2025-10-22T16:06:02.440', 1, 1, 0, N'images/39a0f53a-04ec-430b-8021-d43b8c270431.png', 30.044412, 31.235731, N'El Tahrir Square, Qasr Al Doubara, Bab al Luq, Cairo, 11519, Egypt', N'Õ—Ìﬁ €«»«  »«·ﬁ—» „‰ «·ÿ—Ìﬁ «·”—Ì⁄', N'+201000000000'),
(N'Forest fire near highway', '2025-10-22T16:34:23.780', 1, 1, 0, N'images/39a0f53a-04ec-430b-8021-d43b8c270431.png', 30.044412, 31.235731, N'El Tahrir Square, Qasr Al Doubara, Bab al Luq, Cairo, 11519, Egypt', N'Õ—Ìﬁ €«»«  »«·ﬁ—» „‰ «·ÿ—Ìﬁ «·”—Ì⁄', N'+201000000000'),
( N'Forest fire near highway', '2025-10-22T16:49:22.470', 1, 1, 0, N'images/39a0f53a-04ec-430b-8021-d43b8c270431.png', 30.044412, 31.235731, N'El Tahrir Square, Qasr Al Doubara, Bab al Luq, Cairo, 11519, Egypt', N'Õ—Ìﬁ €«»«  »«·ﬁ—» „‰ «·ÿ—Ìﬁ «·”—Ì⁄', N'+201000000000'),
( N'Forest fire near highway', '2025-10-23T07:56:06.437', 1, 1, 0, N'images/ca4a6e10-0baf-4414-846b-c1c0fd0c035e.png', 30.044412, 31.235731, N'El Tahrir Square, Qasr Al Doubara, Bab al Luq, Cairo, 11519, Egypt', N'Õ—Ìﬁ €«»«  »«·ﬁ—» „‰ «·ÿ—Ìﬁ «·”—Ì⁄', N'+201000000000');



