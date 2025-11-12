codeunit 65402 "Copy Customer Ref to CrMemo"
{
    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Sales-Post", 'OnBeforeSalesCrMemoHeaderInsert', '', true, true)]
    local procedure CopyCustomerRef(SalesHeader: Record "Sales Header"; var SalesCrMemoHeader: Record "Sales Cr.Memo Header")
    begin
        SalesCrMemoHeader."Customer Reference" := SalesHeader."Customer Reference";
    end;
}
