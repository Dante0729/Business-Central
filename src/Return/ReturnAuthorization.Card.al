page 65405 "MNB Return Authorization Card"
{
    PageType = Card;
    SourceTable = "MNB Return Authorization";
    ApplicationArea = All;
    Caption = 'Return Authorization';

    layout
    {
        area(Content)
        {
            group(General)
            {
                field("No."; Rec."No.") { ApplicationArea = All; }
                field("Customer No."; Rec."Customer No.") { ApplicationArea = All; }
                field("Description"; Rec."Description") { ApplicationArea = All; }
            }
        }
    }
}
