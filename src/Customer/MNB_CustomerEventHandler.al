codeunit 65400 "MNB Customer Event Handler"
{
    [EventSubscriber(ObjectType::Table, Database::Customer, 'OnBeforeDeleteEvent', '', true, true)]
    local procedure HandleCustomerOnBeforeDelete(var Rec: Record Customer; RunTrigger: Boolean)
    var
        BonusHeader: Record "MNB Bonus Header";
    begin
        BonusHeader.SetRange("Customer No. ", Rec."No.");
        if BonusHeader.FindFirst() then
            Error('You cannot delete Customer %1 because there is at least one Bonus assigned to this customer.', Rec."No.");
    end;
}
