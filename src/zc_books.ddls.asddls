@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Projection CDS view'
@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: false
define root view entity ZC_BOOKS
  provider contract transactional_query
  as projection on ZI_BOOKS as Books
{
  key BookUuid,
      BookTitle,
      AuthorName,
      Genre,
      IsAvailable,
      LastChangedAt,
      LocalLastChangedAt
}
