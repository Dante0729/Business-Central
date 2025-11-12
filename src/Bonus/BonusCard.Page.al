page 65401 "MNB Bonus Card"
{
    Caption = 'Bonus Card';
    PageType = Document;
    UsageCategory = None;
    SourceTable = "MNB Bonus Header";

    layout
    {
        area(Content)
        {
            group(General)
            {
                Caption = 'General';
                field("No. "; Rec."No. ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bonus number.';
                }
                field("Customer No. "; Rec."Customer No. ")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer number.';
                }
                field("Starting Date"; Rec."Starting Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the starting date.';
                }
                field("Ending Date"; Rec."Ending Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the ending date.';
                }
                field(Status; Rec.Status)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the bonus status.';
                }
                field("Last Released Date"; Rec."Last Released Date")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the date and time when the bonus was last released.';
                }
                field("Customer Name"; Rec."Customer Name")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the customer name.';
                }




            }
            part(Lines; "MNB Bonus Subform")
            {
                ApplicationArea = All;
                Caption = 'Lines';
                SubPageLink = "Document No." = field("No. ");
            }
        }
        area(FactBoxes)
        {
            systempart(Links; Links)
            {
                ApplicationArea = RecordLinks;
            }
            systempart(Notes; Notes)
            {
                ApplicationArea = Notes;
            }
            part(Statistics; "MNB Bonus Statistics")
            {
                SubPageLink = "No. " = field("No. ");
                ApplicationArea = All;
            }
        }

    }

    actions
    {
        area(Navigation)
        {
            action(CustomerCard)
            {
                ApplicationArea = All;
                Caption = 'Customer card';
                ToolTip = 'Open customer card for the bonus.';
                Image = Customer;
                RunObject = page "Customer Card";
                RunPageLink = "No." = field("Customer No. ");
            }
            action(BonusEntries)
            {
                ApplicationArea = All;
                Caption = 'Bonus Entry';
                Image = Entry;
                RunObject = page "MNB Bonus Entries";
                RunPageLink = "Bonus No." = field("No. ");
                ToolTip = 'Open bonus entries.';
            }
        }
        area(Reporting)
        {
            action(Print)
            {
                ApplicationArea = All;
                Caption = 'Print';
                Image = Print;
                RunObject = report "MNB Bonus Printout";
                ToolTip = 'Prints bonus card.';
            }
        }
    }
}