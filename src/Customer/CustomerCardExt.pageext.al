pageextension 65402 "MNB Customer Card Ext" extends "Customer Card"
{
    actions
    {
        addlast(processing)
        {
            action(ReturnAuthorizations)
            {
                Caption = 'Return Authorizations';
                ApplicationArea = All;
                RunObject = page "MNB Return Authorization List";
                RunPageLink = "Customer No." = field("No.");
                Image = Document;
            }
        }
    }
}