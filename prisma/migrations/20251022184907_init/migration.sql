BEGIN TRY

BEGIN TRAN;

-- CreateTable
CREATE TABLE [dbo].[Department] (
    [EmployeeId] NVARCHAR(1000) NOT NULL,
    [department] NVARCHAR(1000) NOT NULL,
    [Location] NVARCHAR(1000) NOT NULL,
    CONSTRAINT [Department_pkey] PRIMARY KEY CLUSTERED ([EmployeeId])
);

-- CreateTable
CREATE TABLE [dbo].[Employee] (
    [ID] NVARCHAR(1000) NOT NULL,
    [FirstName] NVARCHAR(1000) NOT NULL,
    [LastName] NVARCHAR(1000) NOT NULL,
    [EmailAdress] NVARCHAR(1000) NOT NULL,
    [salary] DECIMAL(32,16) NOT NULL,
    [DepartmentId] NVARCHAR(1000) NOT NULL,
    CONSTRAINT [Employee_pkey] PRIMARY KEY CLUSTERED ([ID]),
    CONSTRAINT [Employee_EmailAdress_key] UNIQUE NONCLUSTERED ([EmailAdress])
);

-- AddForeignKey
ALTER TABLE [dbo].[Employee] ADD CONSTRAINT [Employee_DepartmentId_fkey] FOREIGN KEY ([DepartmentId]) REFERENCES [dbo].[Department]([EmployeeId]) ON DELETE NO ACTION ON UPDATE CASCADE;

COMMIT TRAN;

END TRY
BEGIN CATCH

IF @@TRANCOUNT > 0
BEGIN
    ROLLBACK TRAN;
END;
THROW

END CATCH
