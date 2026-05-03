SELECT 
    Shipping_Carriers,
    AVG(Shipping_costs) AS Avg_Shipping_Cost,
    SUM(Revenue_generated) AS Total_Revenue
FROM Supply_Chain_Final
GROUP BY Shipping_Carriers
ORDER BY Avg_Shipping_Cost DESC;

SELECT 
    Product_Type,
    AVG(Defect_rates) AS Avg_Defect_Rate,
    AVG(Manufacturing_costs) AS Avg_Mfg_Cost
FROM Supply_Chain_Final
GROUP BY Product_Type
ORDER BY Avg_Defect_Rate DESC;

CREATE VIEW vw_SupplyChain_Dashboard AS
SELECT 
    *,
    (Revenue_generated - (Manufacturing_costs + Shipping_costs)) AS Net_Profit
FROM Supply_Chain_Final;