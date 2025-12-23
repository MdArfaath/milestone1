using CatalogService as service from '../../srv/service';
annotate service.SalesOrderApproval with @(
    UI.FieldGroup #GeneratedGroup : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Label : 'salesOrderId',
                Value : salesOrderId,
            },
            {
                $Type : 'UI.DataField',
                Label : 'salesOrg',
                Value : salesOrg,
            },
            {
                $Type : 'UI.DataField',
                Label : 'soldToParty',
                Value : soldToParty,
            },
            {
                $Type : 'UI.DataField',
                Label : 'netValue',
                Value : netValue,
            },
            {
                $Type : 'UI.DataField',
                Label : 'Currency_code',
                Value : Currency_code,
            },
            {
                $Type : 'UI.DataField',
                Label : 'approvalStatus',
                Value : approvalStatus,
            },
            {
                $Type : 'UI.DataField',
                Label : 'approverComment',
                Value : approverComment,
            },
        ],
    },
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            ID : 'GeneratedFacet1',
            Label : 'General Information',
            Target : '@UI.FieldGroup#GeneratedGroup',
        },
    ],
    UI.LineItem : [
        {
            $Type : 'UI.DataField',
            Label : 'salesOrderId',
            Value : salesOrderId,
        },
        {
            $Type : 'UI.DataField',
            Label : 'salesOrg',
            Value : salesOrg,
        },
        {
            $Type : 'UI.DataField',
            Label : 'soldToParty',
            Value : soldToParty,
        },
        {
            $Type : 'UI.DataField',
            Label : 'netValue',
            Value : netValue,
        },
        {
            $Type : 'UI.DataField',
            Label : 'Currency_code',
            Value : Currency_code,
        },
    ],
    UI.SelectionPresentationVariant #table : {
        $Type : 'UI.SelectionPresentationVariantType',
        PresentationVariant : {
            $Type : 'UI.PresentationVariantType',
            Visualizations : [
                '@UI.LineItem',
            ],
        },
        SelectionVariant : {
            $Type : 'UI.SelectionVariantType',
            SelectOptions : [
            ],
        },
    },
    UI.SelectionFields : [
        approvalStatus,
        ID,
        netValue,
    ],
);

annotate service.SalesOrderApproval with {
    approvalStatus @Common.Label : 'approvalStatus'
};

annotate service.SalesOrderApproval with {
    ID @Common.Label : 'ID'
};

annotate service.SalesOrderApproval with {
    netValue @Common.Label : 'netValue'
};

