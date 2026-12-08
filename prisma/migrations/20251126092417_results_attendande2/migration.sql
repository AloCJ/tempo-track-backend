-- DropTable
DROP TABLE `attendance_rule_results`;

-- CreateTable
CREATE TABLE `AttendanceRuleResult` (
    `id` VARCHAR(191) NOT NULL,
    `employee_id` VARCHAR(191) NOT NULL,
    `attendanceId` VARCHAR(191) NOT NULL,
    `rule_in_id` VARCHAR(191) NULL,
    `rule_lunch_id` VARCHAR(191) NULL,
    `status_in` VARCHAR(191) NULL,
    `minutes_late_in` INTEGER NULL,
    `status_lunch` VARCHAR(191) NULL,
    `minutes_late_lunch` INTEGER NULL,
    `createdAt` DATETIME(3) NOT NULL DEFAULT CURRENT_TIMESTAMP(3),

    UNIQUE INDEX `AttendanceRuleResult_attendanceId_key`(`attendanceId`),
    PRIMARY KEY (`id`)
) DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- AddForeignKey
ALTER TABLE `AttendanceRuleResult`
ADD CONSTRAINT `AttendanceRuleResult_employee_id_fkey`
FOREIGN KEY (`employee_id`) REFERENCES `Employee`(`id`)
ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AttendanceRuleResult`
ADD CONSTRAINT `AttendanceRuleResult_attendanceId_fkey`
FOREIGN KEY (`attendanceId`) REFERENCES `Attendance`(`id`)
ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AttendanceRuleResult`
ADD CONSTRAINT `AttendanceRuleResult_rule_in_id_fkey`
FOREIGN KEY (`rule_in_id`) REFERENCES `rules`(`id`)
ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE `AttendanceRuleResult`
ADD CONSTRAINT `AttendanceRuleResult_rule_lunch_id_fkey`
FOREIGN KEY (`rule_lunch_id`) REFERENCES `rules`(`id`)
ON DELETE SET NULL ON UPDATE CASCADE;