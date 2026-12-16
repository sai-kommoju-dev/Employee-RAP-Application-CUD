@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface CDS view for Employees table'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_EMPLOYEES
  as select from zemployees
{
  key employee_uuid         as EmployeeUuid,
      employee_name         as EmployeeName,
      department            as Department,
      joining_date          as JoiningDate,
      last_changed_at       as LastChangedAt,
      local_last_changed_at as LocalLastChangedAt
}
