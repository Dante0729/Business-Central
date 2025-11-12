page 65404 "MNB Bonus Statistics"
{
    Caption = 'Statistics';
    PageType = CardPart;
    ApplicationArea = All;
    UsageCategory = None;
    SourceTable = "MNB Bonus Header";
    Editable = false;
    layout
    {
        area(Content)
        {

            field("No. "; Rec."No. ")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies bonus number.';
            }
            field("Bonus Amount"; Rec."Bonus Amount")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies total amout for bonus';
            }




        }
    }


}