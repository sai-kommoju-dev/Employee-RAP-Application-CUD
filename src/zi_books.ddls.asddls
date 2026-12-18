@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Interface CDS view for Books'
@Metadata.ignorePropagatedAnnotations: true
define root view entity ZI_BOOKS
  as select from zbooks
{
  key book_uuid             as BookUuid,
      book_title            as BookTitle,
      author_name           as AuthorName,
      genre                 as Genre,
      is_available          as IsAvailable,
      @Semantics.systemDateTime.lastChangedAt: true
      last_changed_at       as LastChangedAt,
      @Semantics.systemDateTime.localInstanceLastChangedAt: true
      local_last_changed_at as LocalLastChangedAt
}
