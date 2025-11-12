pageextension 65400 "MNB Sales & Receivables Setup" extends "Sales & Receivables Setup"
{
    layout
    {
        addlast("Number Series")
        {
            field("MNB Bonus Nos"; Rec."MNB Bonus Nos")
            {
                ApplicationArea = Basic, Suite;
                ToolTip = 'Specifies the code for the number series that will be used to assign numbers to bonuses.';
            }
            field("MNB Return Auth Nos."; Rec."MNB Return Auth Nos.")
            {
                ApplicationArea = All;
                ToolTip = 'Specifies the number series used for return authorizations.';
            }


        }
    }
}