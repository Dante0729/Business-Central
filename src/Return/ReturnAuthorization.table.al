table 65403 "MNB Return Authorization"
{
    Caption = 'Return Authorization';
    DataClassification = CustomerContent;

    fields
    {
        field(1; "No."; Code[20])
        {
            Caption = 'No.';
            DataClassification = CustomerContent;
            trigger OnValidate()
            begin
                TestNoSeries();
            end;
        }

        field(2; "Customer No."; Code[20])
        {
            Caption = 'Customer No.';
            DataClassification = CustomerContent;
            TableRelation = Customer;
        }

        field(3; "Description"; Text[100])
        {
            Caption = 'Description';
            DataClassification = CustomerContent;
        }
    }

    keys
    {
        key(PK; "No.")
        {
            Clustered = true;
        }
    }
    trigger OnInsert()
    var
        SalesSetup: Record "Sales & Receivables Setup";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." = '' then begin
            SalesSetup.Get();
            SalesSetup.TestField("MNB Return Auth Nos.");
            "No." := NoSeries.GetNextNo(
               SalesSetup."MNB Return Auth Nos.",
               WorkDate(),
               true
            )

        end;
    end;

    local procedure TestNoSeries()
    var
        SalesSetup: Record "Sales & Receivables Setup";
        NoSeries: Codeunit "No. Series";
    begin
        if "No." <> xRec."No." then begin
            SalesSetup.Get();
            NoSeries.TestManual(SalesSetup."MNB Return Auth Nos.");
        end;
    end;
}
