@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection CDS view'
@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZC_EMPLOYEES
  provider contract transactional_query
  as projection on ZI_EMPLOYEES
{
  key EmployeeUuid,
      EmployeeName,
      Department,
      JoiningDate,
      LastChangedAt,
      LocalLastChangedAt
}
