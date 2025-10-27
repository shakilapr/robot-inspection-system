% --- export_membership_functions.m ---
%
% This script loads a Fuzzy Inference System (FIS) file
% and exports all its input and output membership function
% parameters to a text file.

% --- CONFIGURATION ---
% Change this to 'Navigational System.fis' or 'Fault Detection.fis' as needed
fis_file_to_read = 'Fault Detection.fis'; 
output_txt_file = 'membership_functions_export.txt';
% ---------------------

fis = readfis(fis_file_to_read); % Load your FIS

fileID = fopen(output_txt_file,'w'); % Open a file to write

fprintf(fileID, '--- Membership Functions for %s ---\n\n', fis_file_to_read);

% Loop through each input variable
fprintf(fileID, '--- INPUTS ---\n');
for i = 1:length(fis.Inputs)
    fprintf(fileID, 'Input %d: %s\n', i, fis.Inputs(i).Name);
    for j = 1:length(fis.Inputs(i).MembershipFunctions)
        mf = fis.Inputs(i).MembershipFunctions(j);
        fprintf(fileID, '\tMF %d: %s, Type: %s, Parameters: %s\n', ...
                j, mf.Name, mf.Type, mat2str(mf.Parameters));
    end
end

% Loop through each output variable
fprintf(fileID, '\n--- OUTPUTS ---\n');
for i = 1:length(fis.Outputs)
    fprintf(fileID, 'Output %d: %s\n', i, fis.Outputs(i).Name);
    for j = 1:length(fis.Outputs(i).MembershipFunctions)
        mf = fis.Outputs(i).MembershipFunctions(j);
        fprintf(fileID, '\tMF %d: %s, Type: %s, Parameters: %s\n', ...
                j, mf.Name, mf.Type, mat2str(mf.Parameters));
    end
end

fclose(fileID); % Close the file

fprintf('Successfully exported membership functions to %s\n', output_txt_file);
