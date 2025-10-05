function ImageProcessingApp
    %% Création de la fenêtre principale et des axes d'affichage
    fig = figure('Name', 'Application de Traitement d''Image', ...
        'NumberTitle', 'off', 'MenuBar', 'none', 'Toolbar', 'none', ...
        'Position', [100 100 1200 700]);
    
    axOriginal = axes('Parent', fig, 'Units', 'normalized', ...
                      'Position', [0.05, 0.55, 0.4, 0.4]);
    title(axOriginal, 'Image Originale'); 
    axis(axOriginal, 'on');
    
    axTraitee = axes('Parent', fig, 'Units', 'normalized', ...
                     'Position', [0.55, 0.55, 0.4, 0.4]);
    title(axTraitee, 'Image Traitée');
    axis(axTraitee, 'on');
    
    axHistogramOriginal = axes('Parent', fig, 'Units', 'normalized', ...
                       'Position', [0.05, 0.05, 0.4, 0.35]);
    title(axHistogramOriginal, 'Histogramme Original');
    xlabel(axHistogramOriginal, 'Intensité');
    ylabel(axHistogramOriginal, 'Nombre de pixels');
    
    axHistogramTraitee = axes('Parent', fig, 'Units', 'normalized', ...
                       'Position', [0.55, 0.05, 0.4, 0.35]);
    title(axHistogramTraitee, 'Histogramme Traité');
    xlabel(axHistogramTraitee, 'Intensité');
    ylabel(axHistogramTraitee, 'Nombre de pixels');
    
    % Stockage des handles et de l'image d'origine
    setappdata(fig, 'axOriginal', axOriginal);
    setappdata(fig, 'axTraitee', axTraitee);
    setappdata(fig, 'axHistogramOriginal', axHistogramOriginal);
    setappdata(fig, 'axHistogramTraitee', axHistogramTraitee);
    setappdata(fig, 'imageOriginale', []);
    
    %% Création des menus
    menuFichier = uimenu(fig, 'Text', 'Fichier');
    uimenu(menuFichier, 'Text', 'Ouvrir', 'MenuSelectedFcn', @ouvrirImage);
    uimenu(menuFichier, 'Text', 'Enregistrer', 'MenuSelectedFcn', @enregistrerImage);
    uimenu(menuFichier, 'Text', 'Quitter', 'MenuSelectedFcn', @(src,evt) close(fig));
    
    menuOpPonctuelle = uimenu(fig, 'Text', 'Opération Ponctuelle');
    uimenu(menuOpPonctuelle, 'Text', 'Contraste', 'MenuSelectedFcn', @appliquerContraste);
    uimenu(menuOpPonctuelle, 'Text', 'Histogramme', 'MenuSelectedFcn', @appliquerHistogramme);
    uimenu(menuOpPonctuelle, 'Text', 'Décalage Additif', 'MenuSelectedFcn', @appliquerDecalageAdditif);
    uimenu(menuOpPonctuelle, 'Text', 'Mise à l''échelle Multiplicative', 'MenuSelectedFcn', @appliquerMiseAEchelleMultiplicative);
    uimenu(menuOpPonctuelle, 'Text', 'Inversion', 'MenuSelectedFcn', @appliquerInversion);
    uimenu(menuOpPonctuelle, 'Text', 'Seuillage', 'MenuSelectedFcn', @appliquerSeuillage);
    
    menuBruit = uimenu(fig, 'Text', 'Bruit');
    uimenu(menuBruit, 'Text', 'Gaussien', 'MenuSelectedFcn', @ajouterBruitGaussien);
    uimenu(menuBruit, 'Text', 'Poivre et Sel', 'MenuSelectedFcn', @ajouterBruitPoivreSel);
    
    menuFiltreFreq = uimenu(fig, 'Text', 'Filtre Fréquentiel');
    uimenu(menuFiltreFreq, 'Text', 'Filtre Passe-bas Idéal', 'MenuSelectedFcn', @appliquerFPB);
    uimenu(menuFiltreFreq, 'Text', 'Filtre Passe-bas de Butterworth', 'MenuSelectedFcn', @appliquerFPBB);
    uimenu(menuFiltreFreq, 'Text', 'Filtre Passe-haut Idéal', 'MenuSelectedFcn', @appliquerFPH);
    uimenu(menuFiltreFreq, 'Text', 'Filtre Passe-haut de Butterworth', 'MenuSelectedFcn', @appliquerFPHB);
    uimenu(menuFiltreFreq, 'Text', 'Rehaussement des Hautes Fréquences', 'MenuSelectedFcn', @appliquerRehaussementHF);
    uimenu(menuFiltreFreq, 'Text', 'Filtre Passe-bande', 'MenuSelectedFcn', @appliquerFiltrePasseBande);
    uimenu(menuFiltreFreq, 'Text', 'Filtre Spectral Local', 'MenuSelectedFcn', @appliquerFiltreSpectralLocal);
    uimenu(menuFiltreFreq, 'Text', 'Filtre à Rejection de Bande', 'MenuSelectedFcn', @appliquerFiltreRejectionBande);
    uimenu(menuFiltreFreq, 'Text', 'Filtre Homomorphique', 'MenuSelectedFcn', @appliquerFiltreHomomorphique);
    
    menuFiltrePB = uimenu(fig, 'Text', 'Filtre Passe-bas');
      menuFiltrePBLin = uimenu(menuFiltrePB, 'Text', 'Filtre Linéaire');
      uimenu(menuFiltrePBLin, 'Text', 'Moyenneur 3x3', 'MenuSelectedFcn', @appliquerMoyenneur33);
      uimenu(menuFiltrePBLin, 'Text', 'Moyenneur 5x5', 'MenuSelectedFcn', @appliquerMoyenneur55);
      uimenu(menuFiltrePBLin, 'Text', 'Filtre Gaussien 3x3', 'MenuSelectedFcn', @appliquerGaussien33);
      uimenu(menuFiltrePBLin, 'Text', 'Filtre Gaussien 5x5', 'MenuSelectedFcn', @appliquerGaussien55);
      uimenu(menuFiltrePBLin, 'Text', 'Pyramidal', 'MenuSelectedFcn', @appliquerPyramidal);
      uimenu(menuFiltrePBLin, 'Text', 'Conique', 'MenuSelectedFcn', @appliquerConique);
      menuFiltrePBNonLin = uimenu(menuFiltrePB, 'Text', 'Filtre Non Linéaire');
      uimenu(menuFiltrePBNonLin, 'Text', 'Médian', 'MenuSelectedFcn', @appliquerMedian);
    
    menuFiltrePH = uimenu(fig, 'Text', 'Filtre Passe-haut');
    uimenu(menuFiltrePH, 'Text', 'Gradient', 'MenuSelectedFcn', @appliquerGradient);
    uimenu(menuFiltrePH, 'Text', 'Sobel', 'MenuSelectedFcn', @appliquerSobel);
    uimenu(menuFiltrePH, 'Text', 'Prewitt', 'MenuSelectedFcn', @appliquerPrewitt);
    uimenu(menuFiltrePH, 'Text', 'Robert', 'MenuSelectedFcn', @appliquerRobert);
    uimenu(menuFiltrePH, 'Text', 'Laplacien', 'MenuSelectedFcn', @appliquerLaplacien);
    uimenu(menuFiltrePH, 'Text', 'Canny', 'MenuSelectedFcn', @appliquerCanny);
    uimenu(menuFiltrePH, 'Text', 'Kirsch', 'MenuSelectedFcn', @appliquerKirsch);
    uimenu(menuFiltrePH, 'Text', 'Marr-Hildreth', 'MenuSelectedFcn', @appliquerMarrHildreth);
    
    menuMorphologie = uimenu(fig, 'Text', 'Morphologie');
    uimenu(menuMorphologie, 'Text', 'Érosion', 'MenuSelectedFcn', @appliquerErosion);
    uimenu(menuMorphologie, 'Text', 'Dilatation', 'MenuSelectedFcn', @appliquerDilatation);
    uimenu(menuMorphologie, 'Text', 'Ouverture', 'MenuSelectedFcn', @appliquerOuverture);
    uimenu(menuMorphologie, 'Text', 'Fermeture', 'MenuSelectedFcn', @appliquerFermeture);
    uimenu(menuMorphologie, 'Text', 'Gradient Interne', 'MenuSelectedFcn', @appliquerGradientInterne);
    uimenu(menuMorphologie, 'Text', 'Gradient Externe', 'MenuSelectedFcn', @appliquerGradientExterne);
    uimenu(menuMorphologie, 'Text', 'Gradient Morphologique', 'MenuSelectedFcn', @appliquerGradientMorphologique);
    
    menuPointsInteret = uimenu(fig, 'Text', 'Point d''Intérêt');
    uimenu(menuPointsInteret, 'Text', 'SUSAN', 'MenuSelectedFcn', @appliquerSusan);
    uimenu(menuPointsInteret, 'Text', 'Harris', 'MenuSelectedFcn', @appliquerHarris);
    
    %% CALLBACKS
    
    function ouvrirImage(~,~)
         [fichier, chemin] = uigetfile({'*.jpg;*.png;*.bmp;*.tif', 'Fichiers image (*.jpg, *.png, *.bmp, *.tif)'});
         if isequal(fichier,0), return; end
         img = imread(fullfile(chemin, fichier));
         img = im2double(img);
         setappdata(fig, 'imageOriginale', img);
         imshow(img, 'Parent', axOriginal);
         axis(axOriginal, 'on');
         updateHistogram(axHistogramOriginal, img);
    end

    function enregistrerImage(~,~)
         imgTraitee = getimage(axTraitee);
         if isempty(imgTraitee)
             errordlg('Aucune image traitée à enregistrer.', 'Erreur');
             return;
         end
         [fichier, chemin] = uiputfile({'*.jpg','Image JPEG (*.jpg)'; '*.png','Image PNG (*.png)'; '*.bmp','Image Bitmap (*.bmp)'}, 'Enregistrer l''image');
         if isequal(fichier,0), return; end
         imwrite(imgTraitee, fullfile(chemin, fichier));
    end

    function appliquerContraste(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         prompt = {'Valeur minimale (0-1):', 'Valeur maximale (0-1):'};
         dlgTitle = 'Ajustement du contraste';
         defaultVals = {num2str(min(img(:))), num2str(max(img(:)))};
         reponse = inputdlg(prompt, dlgTitle, [1 35], defaultVals);
         if isempty(reponse), return; end
         lowIn = str2double(reponse{1});
         highIn = str2double(reponse{2});
         if isnan(lowIn) || isnan(highIn) || highIn <= lowIn
             errordlg('La valeur maximale doit être supérieure à la valeur minimale.', 'Erreur');
             return;
         end
         imgTraitee = (img - lowIn) / (highIn - lowIn);
         imshow(imgTraitee, 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function appliquerHistogramme(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         if size(img,3)==3
             img = 0.2989*img(:,:,1)+0.5870*img(:,:,2)+0.1140*img(:,:,3);
         end
         % Normalisation
         minVal = min(img(:)); maxVal = max(img(:));
         if maxVal==minVal, imgNorm = img; 
         else, imgNorm = (img-minVal)/(maxVal-minVal); 
         end
         imgGray = uint8(255*imgNorm);
         counts = zeros(1,256);
         for i = 1:numel(imgGray)
             val = double(imgGray(i));
             bin = min(256, max(1, round(val*255/255)+1));
             counts(bin) = counts(bin) + 1;
         end
         figure('Name','Histogramme');
         bar(0:255, counts, 'FaceColor', [0.2 0.2 0.5]);
         xlim([0 255]); xlabel('Intensité'); ylabel('Nombre de pixels');
         title('Histogramme');
    end

    function appliquerDecalageAdditif(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         prompt = {'Entrez la valeur additive:'};
         reponse = inputdlg(prompt, 'Décalage Additif', [1 35], {'0.1'});
         if isempty(reponse), return; end
         decalage = str2double(reponse{1});
         imgTraitee = img + decalage;
         imshow(imgTraitee, [], 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function appliquerMiseAEchelleMultiplicative(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         prompt = {'Entrez le facteur multiplicatif:'};
         reponse = inputdlg(prompt, 'Mise à l''échelle Multiplicative', [1 35], {'1.5'});
         if isempty(reponse), return; end
         facteur = str2double(reponse{1});
         imgTraitee = img * facteur;
         imshow(imgTraitee, [], 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function appliquerInversion(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         imgTraitee = 1 - img;
         imshow(imgTraitee, 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function appliquerSeuillage(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         if size(img,3)==3
             img = 0.2989*img(:,:,1)+0.5870*img(:,:,2)+0.1140*img(:,:,3);
         end
         prompt = {'Entrez le seuil (entre 0 et 1):'};
         reponse = inputdlg(prompt, 'Seuillage', [1 35], {'0.5'});
         if isempty(reponse), return; end
         seuil = str2double(reponse{1});
         imgTraitee = double(img)>seuil;
         imshow(imgTraitee, 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function ajouterBruitGaussien(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         prompt = {'Entrez la variance du bruit gaussien (ex: 0.01):'};
         reponse = inputdlg(prompt, 'Bruit Gaussien', [1 35], {'0.01'});
         if isempty(reponse), return; end
         var = str2double(reponse{1});
         noise = sqrt(var)*randn(size(img));
         imgTraitee = img + noise;
         imshow(imgTraitee, 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function ajouterBruitPoivreSel(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         prompt = {'Entrez la densité du bruit (ex: 0.05):'};
         reponse = inputdlg(prompt, 'Bruit Poivre et Sel', [1 35], {'0.05'});
         if isempty(reponse), return; end
         densite = str2double(reponse{1});
         imgTraitee = img;
         numPixels = numel(img);
         numSalt = round(densite*numPixels/2);
         numPepper = numSalt;
         idx = randperm(numPixels);
         imgTraitee(idx(1:numSalt)) = 1;
         imgTraitee(idx(numSalt+1:numSalt+numPepper)) = 0;
         imshow(imgTraitee, 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function appliquerFPB(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         if size(img,3)==3, img = 0.2989*img(:,:,1)+0.5870*img(:,:,2)+0.1140*img(:,:,3); end
         F = fftshift(fft2(img));
         [M,N] = size(img);
         [U,V] = meshgrid(1:N, 1:M);
         uc = ceil(N/2); vc = ceil(M/2);
         prompt = {'Fréquence de coupure (en pixels):'};
         reponse = inputdlg(prompt, 'FPB (Passe-bas Idéal)', [1 35], {'50'});
         if isempty(reponse), return; end
         D0 = str2double(reponse{1});
         D = sqrt((U-uc).^2 + (V-vc).^2);
         H = double(D<=D0);
         G = F.*H;
         imgTraitee = real(ifft2(ifftshift(G)));
         imgTraitee = mat2gray(imgTraitee);
         imshow(imgTraitee, 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function appliquerFPBB(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         if size(img,3)==3, img = 0.2989*img(:,:,1)+0.5870*img(:,:,2)+0.1140*img(:,:,3); end
         F = fftshift(fft2(img));
         [M,N] = size(img);
         [U,V] = meshgrid(1:N, 1:M);
         uc = ceil(N/2); vc = ceil(M/2);
         prompt = {'Fréquence de coupure (en pixels):', 'Ordre du filtre:'};
         reponse = inputdlg(prompt, 'FPBB (Butterworth passe-bas)', [1 35], {'50','2'});
         if isempty(reponse), return; end
         D0 = str2double(reponse{1});
         n = str2double(reponse{2});
         D = sqrt((U-uc).^2 + (V-vc).^2);
         H = 1./(1+(D./D0).^(2*n));
         G = F.*H;
         imgTraitee = real(ifft2(ifftshift(G)));
         imgTraitee = mat2gray(imgTraitee);
         imshow(imgTraitee, 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function appliquerFPH(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         if size(img,3)==3, img = 0.2989*img(:,:,1)+0.5870*img(:,:,2)+0.1140*img(:,:,3); end
         F = fftshift(fft2(img));
         [M,N] = size(img);
         [U,V] = meshgrid(1:N, 1:M);
         uc = ceil(N/2); vc = ceil(M/2);
         prompt = {'Fréquence de coupure (en pixels):'};
         reponse = inputdlg(prompt, 'FPH (Passe-haut Idéal)', [1 35], {'30'});
         if isempty(reponse), return; end
         D0 = str2double(reponse{1});
         D = sqrt((U-uc).^2 + (V-vc).^2);
         H = double(D>=D0);
         G = F.*H;
         imgTraitee = real(ifft2(ifftshift(G)));
         imgTraitee = mat2gray(imgTraitee);
         imshow(imgTraitee, 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function appliquerFPHB(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         if size(img,3)==3, img = 0.2989*img(:,:,1)+0.5870*img(:,:,2)+0.1140*img(:,:,3); end
         F = fftshift(fft2(img));
         [M,N] = size(img);
         [U,V] = meshgrid(-floor(N/2):ceil(N/2)-1, -floor(M/2):ceil(M/2)-1);
         prompt = {'Fréquence de coupure (en pixels):', 'Ordre du filtre:'};
         reponse = inputdlg(prompt, 'FPHB (Butterworth passe-haut)', [1 35], {'30','2'});
         if isempty(reponse), return; end
         D0 = str2double(reponse{1});
         n = str2double(reponse{2});
         D = sqrt(U.^2 + V.^2);
         H = 1./(1+(D0./(D+eps)).^(2*n));
         G = F.*H;
         imgTraitee = real(ifft2(ifftshift(G)));
         imgTraitee = mat2gray(imgTraitee);
         imshow(imgTraitee, 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function appliquerRehaussementHF(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         if size(img,3)==3, img = 0.2989*img(:,:,1)+0.5870*img(:,:,2)+0.1140*img(:,:,3); end
         F = fftshift(fft2(img));
         [M,N] = size(img);
         [U,V] = meshgrid(1:N, 1:M);
         uc = ceil(N/2); vc = ceil(M/2);
         prompt = {'Fréquence de coupure (en pixels):','Facteur de rehaussement:'};
         reponse = inputdlg(prompt, 'Rehaussement des Hautes Fréquences', [1 35], {'30','1.5'});
         if isempty(reponse), return; end
         D0 = str2double(reponse{1});
         k = str2double(reponse{2});
         D = sqrt((U-uc).^2+(V-vc).^2);
         H = 1 + k*double(D>=D0);
         G = F.*H;
         imgTraitee = real(ifft2(ifftshift(G)));
         imgTraitee = mat2gray(imgTraitee);
         imshow(imgTraitee, 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function appliquerFiltrePasseBande(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         if size(img,3)==3, img = 0.2989*img(:,:,1)+0.5870*img(:,:,2)+0.1140*img(:,:,3); end
         F = fftshift(fft2(img));
         [M,N] = size(img);
         [U,V] = meshgrid(1:N, 1:M);
         uc = ceil(N/2); vc = ceil(M/2);
         prompt = {'Fréquence basse (en pixels):','Fréquence haute (en pixels):'};
         reponse = inputdlg(prompt, 'Filtre Passe-bande', [1 35], {'30','60'});
         if isempty(reponse), return; end
         D_low = str2double(reponse{1});
         D_high = str2double(reponse{2});
         D = sqrt((U-uc).^2+(V-vc).^2);
         H = double((D>=D_low)&(D<=D_high));
         G = F.*H;
         imgTraitee = real(ifft2(ifftshift(G)));
         imgTraitee = mat2gray(imgTraitee);
         imshow(imgTraitee, 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function appliquerFiltreSpectralLocal(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         if size(img,3)==3, img = 0.2989*img(:,:,1)+0.5870*img(:,:,2)+0.1140*img(:,:,3); end
         F = fftshift(fft2(img));
         [M,N] = size(img);
         [U,V] = meshgrid(1:N, 1:M);
         uc = ceil(N/2); vc = ceil(M/2);
         prompt = {'Rayon de la région (en pixels):'};
         reponse = inputdlg(prompt, 'Filtre Spectral Local', [1 35], {'20'});
         if isempty(reponse), return; end
         rayon = str2double(reponse{1});
         D = sqrt((U-uc).^2+(V-vc).^2);
         H = double(D<=rayon);
         G = F.*H;
         imgTraitee = real(ifft2(ifftshift(G)));
         imgTraitee = mat2gray(imgTraitee);
         imshow(imgTraitee, 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function appliquerFiltreRejectionBande(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         if size(img,3)==3, img = 0.2989*img(:,:,1)+0.5870*img(:,:,2)+0.1140*img(:,:,3); end
         F = fftshift(fft2(img));
         [M,N] = size(img);
         [U,V] = meshgrid(1:N, 1:M);
         uc = ceil(N/2); vc = ceil(M/2);
         prompt = {'Fréquence basse de rejet (en pixels):','Fréquence haute de rejet (en pixels):'};
         reponse = inputdlg(prompt, 'Filtre à Rejection de Bande', [1 35], {'30','60'});
         if isempty(reponse), return; end
         D_low = str2double(reponse{1});
         D_high = str2double(reponse{2});
         D = sqrt((U-uc).^2+(V-vc).^2);
         H = double((D < D_low) | (D > D_high));
         G = F.*H;
         imgTraitee = real(ifft2(ifftshift(G)));
         imgTraitee = mat2gray(imgTraitee);
         imshow(imgTraitee, 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function appliquerFiltreHomomorphique(~,~)
         img = getappdata(fig, 'imageOriginale');
         if isempty(img), errordlg('Veuillez ouvrir une image d''abord.','Erreur'); return; end
         img = im2double(img);
         if size(img,3)==3, img = 0.2989*img(:,:,1)+0.5870*img(:,:,2)+0.1140*img(:,:,3); end
         imgLog = log(1+double(img));
         F = fftshift(fft2(imgLog));
         [M,N] = size(img);
         [U,V] = meshgrid(1:N, 1:M);
         uc = ceil(N/2); vc = ceil(M/2);
         prompt = {'Fréquence de coupure (en pixels):','Gamma Haut (ex: 1.5):','Gamma Bas (ex: 0.5):'};
         reponse = inputdlg(prompt, 'Filtre Homomorphique', [1 35], {'30','1.5','0.5'});
         if isempty(reponse), return; end
         D0 = str2double(reponse{1});
         gammaH = str2double(reponse{2});
         gammaL = str2double(reponse{3});
         D = sqrt((U-uc).^2+(V-vc).^2);
         H = (gammaH - gammaL)*(1 - exp(-(D.^2)/(2*D0^2))) + gammaL;
         G = F.*H;
         imgFiltered = real(ifft2(ifftshift(G)));
         imgTraitee = exp(imgFiltered)-1;
         imgTraitee = mat2gray(imgTraitee);
         imshow(imgTraitee, 'Parent', axTraitee);
         axis(axTraitee, 'on');
         updateHistogram(axHistogramTraitee, imgTraitee);
    end

    %% Filtres Passe-bas linéaires et non linéaires
    
    function appliquerMoyenneur33(~,~)
        % Récupération de l'image depuis l'application
        img = getappdata(fig, 'imageOriginale');
        if isempty(img)
            errordlg('Veuillez ouvrir une image d''abord.','Erreur');
            return;
        end
        img = im2double(img);

        % Si l'image est en couleur, on la convertit en 3 canaux en appliquant le filtre sur chacun
        if ndims(img) == 3
            [n, m, ~] = size(img);
            b = img;  % Initialisation du résultat
            H = (1/9) * ones(3,3);
            % Parcours des pixels intérieurs
            for x = 2 : n-1
                for y = 2 : m-1
                    for ch = 1 : 3
                        f = img(x-1:x+1, y-1:y+1, ch);
                        v = f .* H;
                        b(x,y,ch) = sum(v(:));
                    end
                end
            end
            imgTraitee = b;
        else
            [n, m] = size(img);
            b = img;
            H = (1/9) * ones(3,3);
            for x = 2 : n-1
                for y = 2 : m-1
                    f = img(x-1:x+1, y-1:y+1);
                    v = f .* H;
                    b(x,y) = sum(v(:));
                end
            end
            imgTraitee = b;
        end

        % Normalisation de l'image traitée
        minVal = min(imgTraitee(:));
        maxVal = max(imgTraitee(:));
        if maxVal ~= minVal
            imgTraitee = (imgTraitee - minVal) / (maxVal - minVal);
        end

        % Affichage de l'image traitée et mise à jour de l'histogramme
        imshow(imgTraitee, 'Parent', axTraitee);
        axis(axTraitee, 'on');
        updateHistogram(axHistogramTraitee, imgTraitee);
    end

    function appliquerMoyenneur55(~,~)
    % Récupération de l'image originale
    img = getappdata(fig, 'imageOriginale');
    if isempty(img)
        errordlg('Veuillez ouvrir une image d''abord.','Erreur');
        return;
    end
    
    % Conversion en double et, si nécessaire, en niveaux de gris
    img = double(img);
    if ndims(img) == 3
        img = 0.2989 * img(:,:,1) + 0.5870 * img(:,:,2) + 0.1140 * img(:,:,3);
    end
    
    % Récupération des dimensions de l'image
    [n, m] = size(img);
    b = img;  % On initialise la sortie par copie de l'image
    
    % Définition du kernel moyenneur 5x5
    H = (1/25) * ones(5,5);
    
    % Application du filtre sur les pixels intérieurs (pour éviter de traiter les bords)
    for x = 3 : n-2
        for y = 3 : m-2
            f = img(x-2:x+2, y-2:y+2);
            v = f .* H;
            b(x,y) = sum(v(:));
        end
    end
    
    % Conversion en uint8 pour l'affichage
    b = uint8(b);
    
    % Affichage et mise à jour de l'histogramme
    imshow(b, 'Parent', axTraitee);
    axis(axTraitee, 'on');
    updateHistogram(axHistogramTraitee, b);
    end

    function appliquerGaussien33(~,~)
    % Récupération de l'image originale
    img = getappdata(fig, 'imageOriginale');
    if isempty(img)
        errordlg('Veuillez ouvrir une image d''abord.','Erreur');
        return;
    end
    img = im2double(img);
    % Conversion en niveaux de gris si nécessaire
    if ndims(img) == 3
        img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
    end

    % Définition du kernel gaussien 3x3 (sigma = 0.5)
    taille = 3; sigma = 0.5;
    centre = (taille+1)/2;
    [X, Y] = meshgrid(1:taille, 1:taille);
    kernel = exp(-((X-centre).^2 + (Y-centre).^2)/(2*sigma^2));
    kernel = kernel / sum(kernel(:));

    [m, n] = size(img);
    b = img;  % On initialise la sortie

    % Application du filtre sur les pixels intérieurs (de 2 à m-1 et 2 à n-1)
    for x = 2 : m-1
        for y = 2 : n-1
            f = img(x-1:x+1, y-1:y+1);
            b(x,y) = sum(f(:) .* kernel(:));
        end
    end

    % Normalisation (facultative)
    minVal = min(b(:)); maxVal = max(b(:));
    if maxVal ~= minVal
        b = (b - minVal) / (maxVal - minVal);
    end

    imshow(b, 'Parent', axTraitee);
    axis(axTraitee, 'on');
    updateHistogram(axHistogramTraitee, b);
    end

    function appliquerGaussien55(~,~)
        img = getappdata(fig, 'imageOriginale');
        if isempty(img)
            errordlg('Veuillez ouvrir une image d''abord.','Erreur');
            return;
        end
        img = im2double(img);
        if ndims(img)==3
            img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
        end

        % Définition du kernel gaussien 5x5 (sigma = 1)
        taille = 5; sigma = 1;
        centre = (taille+1)/2;
        [X, Y] = meshgrid(1:taille, 1:taille);
        kernel = exp(-((X-centre).^2 + (Y-centre).^2)/(2*sigma^2));
        kernel = kernel / sum(kernel(:));

        [m, n] = size(img);
        b = img;
        % Application sur les pixels intérieurs (indices de 3 à m-2, 3 à n-2)
        for x = 3 : m-2
            for y = 3 : n-2
                f = img(x-2:x+2, y-2:y+2);
                b(x,y) = sum(f(:) .* kernel(:));
            end
        end

        minVal = min(b(:)); maxVal = max(b(:));
        if maxVal ~= minVal
            b = (b - minVal) / (maxVal - minVal);
        end

        imshow(b, 'Parent', axTraitee);
        axis(axTraitee, 'on');
        updateHistogram(axHistogramTraitee, b);
    end

    function appliquerPyramidal(~,~)
    img = getappdata(fig, 'imageOriginale');
    if isempty(img)
        errordlg('Veuillez ouvrir une image d''abord.','Erreur');
        return;
    end
    img = im2double(img);
    % Choix de l'échelle (ici echelle = 0.5 pour réduction)
    echelle = 0.5;
    
    % Réduction de l'image par sous-échantillonnage
    pas = round(1/echelle);
    imgReduite = img(1:pas:end, 1:pas:end, :);
    
    % Upsampling par interpolation du voisin le plus proche
    [m, n, c] = size(img);
    [mr, nr, ~] = size(imgReduite);
    imgInterpolee = zeros(m, n, c);
    for k = 1:c
        for i = 1:m
            for j = 1:n
                orig_i = round((i-1)*(mr-1)/(m-1)) + 1;
                orig_j = round((j-1)*(nr-1)/(n-1)) + 1;
                imgInterpolee(i,j,k) = imgReduite(orig_i, orig_j, k);
            end
        end
    end

    minVal = min(imgInterpolee(:)); maxVal = max(imgInterpolee(:));
    if maxVal ~= minVal
        imgInterpolee = (imgInterpolee - minVal) / (maxVal - minVal);
    end

    imshow(imgInterpolee, 'Parent', axTraitee);
    axis(axTraitee, 'on');
    updateHistogram(axHistogramTraitee, imgInterpolee);
    end

    function appliquerConique(~,~)
        img = getappdata(fig, 'imageOriginale');
        if isempty(img)
            errordlg('Veuillez ouvrir une image d''abord.','Erreur');
            return;
        end
        img = im2double(img);
        % Demande de la taille du noyau (impair)
        prompt = {'Taille du noyau (impair):'};
        reponse = inputdlg(prompt, 'Filtre Conique', [1 35], {'5'});
        if isempty(reponse)
            return;
        end
        tailleNoyau = str2double(reponse{1});
        if mod(tailleNoyau,2) ~= 1
            errordlg('La taille du noyau doit être impaire.', 'Erreur');
            return;
        end
        centre = (tailleNoyau+1)/2;
        [X, Y] = meshgrid(1:tailleNoyau, 1:tailleNoyau);
        dist = sqrt((X-centre).^2 + (Y-centre).^2);
        maxDist = max(dist(:));
        kernel = maxDist - dist;
        kernel = kernel / sum(kernel(:));

        [m, n] = size(img);
        b = img;
        % Application du filtre sur les pixels intérieurs
        pad = floor(tailleNoyau/2);
        for x = pad+1 : m-pad
            for y = pad+1 : n-pad
                f = img(x-pad:x+pad, y-pad:y+pad);
                b(x,y) = sum(f(:) .* kernel(:));
            end
        end

        minVal = min(b(:)); maxVal = max(b(:));
        if maxVal ~= minVal
            b = (b - minVal) / (maxVal - minVal);
        end

        imshow(b, 'Parent', axTraitee);
        axis(axTraitee, 'on');
        updateHistogram(axHistogramTraitee, b);
    end

    function appliquerMedian(~,~)
        img = getappdata(fig, 'imageOriginale');
        if isempty(img)
            errordlg('Veuillez ouvrir une image d''abord.','Erreur');
            return;
        end
        img = im2double(img);
        windowSize = 3;
        pad = floor(windowSize/2);
        [m, n, c] = size(img);
        % Si couleur, on traite chaque canal
        if c == 3
            R = img(:,:,1); G = img(:,:,2); B = img(:,:,3);
            for x = pad+1 : m-pad
                for y = pad+1 : n-pad
                    R(x,y) = median(median(img(x-pad:x+pad, y-pad:y+pad, 1)));
                    G(x,y) = median(median(img(x-pad:x+pad, y-pad:y+pad, 2)));
                    B(x,y) = median(median(img(x-pad:x+pad, y-pad:y+pad, 3)));
                end
            end
            b = cat(3, R, G, B);
        else
            b = img;
            for x = pad+1 : m-pad
                for y = pad+1 : n-pad
                    b(x,y) = median(median(img(x-pad:x+pad, y-pad:y+pad)));
                end
            end
        end

        minVal = min(b(:)); maxVal = max(b(:));
        if maxVal ~= minVal
            b = (b - minVal) / (maxVal - minVal);
        end

        imshow(b, 'Parent', axTraitee);
        axis(axTraitee, 'on');
        updateHistogram(axHistogramTraitee, b);
    end

    %% Filtres Passe-haut
    
    function appliquerGradient(~,~)
        img = getappdata(fig, 'imageOriginale');
        if isempty(img)
            errordlg('Veuillez ouvrir une image d''abord.','Erreur');
            return;
        end
        img = im2double(img);
        % Conversion en niveaux de gris
        if ndims(img)==3
            img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
        end

        kernelX = [0 0 0; -0.5 0 0.5; 0 0 0];
        kernelY = [0 -0.5 0; 0 0 0; 0 0 0.5];
        [m, n] = size(img);
        b = zeros(m,n);

        % Calcul de Gx et Gy sur les pixels intérieurs (pour un noyau 3x3)
        Gx = zeros(m,n); Gy = zeros(m,n);
        for x = 2 : m-1
            for y = 2 : n-1
                patch = img(x-1:x+1, y-1:y+1);
                Gx(x,y) = sum(patch(:) .* kernelX(:));
                Gy(x,y) = sum(patch(:) .* kernelY(:));
            end
        end
        G = sqrt(Gx.^2 + Gy.^2);

        minVal = min(G(:)); maxVal = max(G(:));
        if maxVal ~= minVal
            G = (G - minVal) / (maxVal - minVal);
        end

        imshow(G, 'Parent', axTraitee);
        axis(axTraitee, 'on');
        updateHistogram(axHistogramTraitee, G);
    end

    function appliquerSobel(~,~)
        img = getappdata(fig, 'imageOriginale');
        if isempty(img)
            errordlg('Veuillez ouvrir une image d''abord.','Erreur');
            return;
        end
        img = im2double(img);
        if ndims(img)==3
            img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
        end

        kernelX = [-1 0 1; -2 0 2; -1 0 1];
        kernelY = [-1 -2 -1; 0 0 0; 1 2 1];
        [m, n] = size(img);
        Gx = zeros(m,n); Gy = zeros(m,n);
        for x = 2 : m-1
            for y = 2 : n-1
                patch = img(x-1:x+1, y-1:y+1);
                Gx(x,y) = sum(patch(:) .* kernelX(:));
                Gy(x,y) = sum(patch(:) .* kernelY(:));
            end
        end
        G = sqrt(Gx.^2 + Gy.^2);
        minVal = min(G(:)); maxVal = max(G(:));
        if maxVal~=minVal
            G = (G - minVal) / (maxVal - minVal);
        end

        imshow(G, 'Parent', axTraitee);
        axis(axTraitee, 'on');
        updateHistogram(axHistogramTraitee, G);
    end

    function appliquerPrewitt(~,~)
        img = getappdata(fig, 'imageOriginale');
        if isempty(img)
            errordlg('Veuillez ouvrir une image d''abord.','Erreur');
            return;
        end
        img = im2double(img);
        if ndims(img)==3
            img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
        end

        kernelX = [-1 0 1; -1 0 1; -1 0 1];
        kernelY = [-1 -1 -1; 0 0 0; 1 1 1];
        [m, n] = size(img);
        Gx = zeros(m,n); Gy = zeros(m,n);
        for x = 2 : m-1
            for y = 2 : n-1
                patch = img(x-1:x+1, y-1:y+1);
                Gx(x,y) = sum(patch(:) .* kernelX(:));
                Gy(x,y) = sum(patch(:) .* kernelY(:));
            end
        end
        G = sqrt(Gx.^2 + Gy.^2);
        minVal = min(G(:)); maxVal = max(G(:));
        if maxVal~=minVal
            G = (G - minVal) / (maxVal - minVal);
        end

        imshow(G, 'Parent', axTraitee);
        axis(axTraitee, 'on');
        updateHistogram(axHistogramTraitee, G);
    end

    function appliquerRobert(~,~)
        img = getappdata(fig, 'imageOriginale');
        if isempty(img)
            errordlg('Veuillez ouvrir une image d''abord.','Erreur');
            return;
        end
        img = im2double(img);
        if ndims(img)==3
            img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
        end

        kernel1 = [1 0; 0 -1];
        kernel2 = [0 1; -1 0];
        [m, n] = size(img);
        G1 = zeros(m,n); G2 = zeros(m,n);
        % On parcourt de 2 à m et 2 à n (pour un noyau 2x2)
        for x = 2 : m
            for y = 2 : n
                patch = img(x-1:x, y-1:y);
                G1(x,y) = sum(patch(:) .* kernel1(:));
                G2(x,y) = sum(patch(:) .* kernel2(:));
            end
        end
        G = sqrt(G1.^2 + G2.^2);
        minVal = min(G(:)); maxVal = max(G(:));
        if maxVal~=minVal
            G = (G - minVal) / (maxVal - minVal);
        end

        imshow(G, 'Parent', axTraitee);
        axis(axTraitee, 'on');
        updateHistogram(axHistogramTraitee, G);
    end

    function appliquerLaplacien(~,~)
    img = getappdata(fig, 'imageOriginale');
    if isempty(img)
        errordlg('Veuillez ouvrir une image d''abord.','Erreur');
        return;
    end
    img = im2double(img);
    if ndims(img)==3
        img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
    end

    kernel = [0 -1 0; -1 4 -1; 0 -1 0];
    [m, n] = size(img);
    b = zeros(m,n);
    for x = 2 : m-1
        for y = 2 : n-1
            patch = img(x-1:x+1, y-1:y+1);
            b(x,y) = sum(patch(:) .* kernel(:));
        end
    end

    minVal = min(b(:)); maxVal = max(b(:));
    if maxVal~=minVal
        b = (b - minVal) / (maxVal - minVal);
    end

    imshow(b, 'Parent', axTraitee);
    axis(axTraitee, 'on');
    updateHistogram(axHistogramTraitee, b);
end

    function appliquerCanny(~,~)
        img = getappdata(fig, 'imageOriginale');
        if isempty(img)
            errordlg('Veuillez ouvrir une image d''abord.','Erreur');
            return;
        end
        img = im2double(img);
        if ndims(img)==3
            img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
        end
        prompt = {'Seuil bas (0-1):', 'Seuil haut (0-1):'};
        reponse = inputdlg(prompt, 'Canny (simplifié)', [1 35], {'0.1','0.3'});
        if isempty(reponse)
            return;
        end
        lowTh = str2double(reponse{1});
        highTh = str2double(reponse{2});

        % Lissage gaussien 5x5 (sigma = 1)
        taille = 5; sigma = 1;
        centre = (taille+1)/2;
        [X, Y] = meshgrid(1:taille, 1:taille);
        kernelGauss = exp(-((X-centre).^2+(Y-centre).^2)/(2*sigma^2));
        kernelGauss = kernelGauss / sum(kernelGauss(:));
        [m, n] = size(img);
        smooth = img;
        pad = floor(taille/2);
        for x = pad+1 : m-pad
            for y = pad+1 : n-pad
                patch = img(x-pad:x+pad, y-pad:y+pad);
                smooth(x,y) = sum(patch(:) .* kernelGauss(:));
            end
        end

        % Calcul du gradient via Sobel sur l'image lissée
        sobelX = [-1 0 1; -2 0 2; -1 0 1];
        sobelY = [-1 -2 -1; 0 0 0; 1 2 1];
        Gx = zeros(m,n); Gy = zeros(m,n);
        for x = 2 : m-1
            for y = 2 : n-1
                patch = smooth(x-1:x+1, y-1:y+1);
                Gx(x,y) = sum(patch(:) .* sobelX(:));
                Gy(x,y) = sum(patch(:) .* sobelY(:));
            end
        end
        gradMag = sqrt(Gx.^2 + Gy.^2);
        % Seuillage (seulement le seuil haut est utilisé dans cette version simplifiée)
        BW = gradMag > highTh;

        imshow(BW, 'Parent', axTraitee);
        axis(axTraitee, 'on');
        updateHistogram(axHistogramTraitee, BW);
    end

    function appliquerKirsch(~,~)
    img = getappdata(fig, 'imageOriginale');
    if isempty(img)
        errordlg('Veuillez ouvrir une image d''abord.','Erreur');
        return;
    end
    img = im2double(img);
    if ndims(img)==3
        img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
    end

    kirschKernels = { ...
        [5 5 5; -3 0 -3; -3 -3 -3], ...
        [5 5 -3; 5 0 -3; -3 -3 -3], ...
        [5 -3 -3; 5 0 -3; 5 -3 -3], ...
        [-3 -3 -3; 5 0 -3; 5 5 -3], ...
        [-3 -3 -3; -3 0 -3; 5 5 5], ...
        [-3 -3 -3; -3 0 5; -3 5 5], ...
        [-3 -3 5; -3 0 5; -3 -3 5], ...
        [-3 5 5; -3 0 5; -3 -3 -3]  ...
    };

    [m, n] = size(img);
    responses = zeros(m, n);
    % Pour chaque noyau, on calcule la réponse par convolution sur les pixels intérieurs
    for k = 1:8
        currentKernel = kirschKernels{k};
        [ks, ~] = size(currentKernel);
        pad = floor(ks/2);
        resp = zeros(m, n);
        for x = pad+1 : m-pad
            for y = pad+1 : n-pad
                patch = img(x-pad:x+pad, y-pad:y+pad);
                % Calcul de la réponse en valeur absolue
                resp(x,y) = abs(sum(patch(:) .* currentKernel(:)));
            end
        end
        responses = max(responses, resp);
    end

    minVal = min(responses(:)); maxVal = max(responses(:));
    if maxVal~=minVal
        responses = (responses - minVal) / (maxVal - minVal);
    end

    imshow(responses, 'Parent', axTraitee);
    axis(axTraitee, 'on');
    updateHistogram(axHistogramTraitee, responses);
    end

    function appliquerMarrHildreth(~,~)
    img = getappdata(fig, 'imageOriginale');
    if isempty(img)
        errordlg('Veuillez ouvrir une image d''abord.','Erreur');
        return;
    end
    img = im2double(img);
    if ndims(img)==3
        img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
    end

    prompt = {'Taille du filtre LoG (impair):', 'Sigma (ex: 0.5):'};
    reponse = inputdlg(prompt, 'Marr-Hildreth', [1 35], {'7','0.5'});
    if isempty(reponse)
        return;
    end
    filterSize = str2double(reponse{1});
    sigma = str2double(reponse{2});
    if mod(filterSize,2)==0
        errordlg('La taille du filtre doit être impaire.', 'Erreur');
        return;
    end

    centre = (filterSize+1)/2;
    [X, Y] = meshgrid(1:filterSize, 1:filterSize);
    % Calcul du noyau LoG
    LoG = -1/(pi*sigma^4) * (1 - (((X-centre).^2+(Y-centre).^2)/(2*sigma^2))) ...
          .* exp(-((X-centre).^2+(Y-centre).^2)/(2*sigma^2));

    [m, n] = size(img);
    b = zeros(m,n);
    pad = floor(filterSize/2);
    for x = pad+1 : m-pad
        for y = pad+1 : n-pad
            patch = img(x-pad:x+pad, y-pad:y+pad);
            b(x,y) = sum(patch(:) .* LoG(:));
        end
    end

    % Détection de passage par zéro sur les pixels intérieurs
    BW = zeros(m,n);
    for x = 2 : m-1
        for y = 2 : n-1
            patch = b(x-1:x+1, y-1:y+1);
            if (min(patch(:)) < 0) && (max(patch(:)) > 0)
                BW(x,y) = 1;
            end
        end
    end

    imshow(BW, 'Parent', axTraitee);
    axis(axTraitee, 'on');
    updateHistogram(axHistogramTraitee, BW);
    end
    
    
    %% Fonctions Morphologiques
    
    function appliquerErosion(~,~)
    % Récupération de l'image
    img = getappdata(fig, 'imageOriginale');
    if isempty(img)
        errordlg('Veuillez ouvrir une image d''abord.', 'Erreur');
        return;
    end
    % Conversion en double et en niveaux de gris (si image couleur)
    img = im2double(img);
    if size(img,3) == 3
        img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
    end
    % Seuillage pour obtenir l'image binaire
    imgBin = img > 0.5;
    
    % Sélection de l'élément structurant (SE)
    choice = questdlg('Choisissez le type d''élément structurant:', 'Élément Structurant',...
                      'Disque', 'Carré', 'Croix', 'Disque');
    if strcmp(choice, 'Disque')
        prompt = {'Entrez le rayon du disque (ex: 3):'};
        reponse = inputdlg(prompt, 'Disque', [1 35], {'3'});
        if isempty(reponse)
            rayon = 3;
        else
            rayon = str2double(reponse{1});
        end
        diameter = 2*rayon + 1;
        [X, Y] = meshgrid(1:diameter, 1:diameter);
        center = rayon + 1;
        se = ((X - center).^2 + (Y - center).^2) <= rayon^2;
    elseif strcmp(choice, 'Carré')
        prompt = {'Entrez la taille du carré (impair, ex: 3):'};
        reponse = inputdlg(prompt, 'Carré', [1 35], {'3'});
        if isempty(reponse)
            taille = 3;
        else
            taille = str2double(reponse{1});
        end
        if mod(taille, 2) ~= 1
            errordlg('La taille doit être impaire.', 'Erreur');
            se = ones(3);
        else
            se = ones(taille);
        end
    elseif strcmp(choice, 'Croix')
        prompt = {'Entrez la taille de la croix (impair, ex: 3):'};
        reponse = inputdlg(prompt, 'Croix', [1 35], {'3'});
        if isempty(reponse)
            taille = 3;
        else
            taille = str2double(reponse{1});
        end
        if mod(taille, 2) ~= 1
            errordlg('La taille doit être impaire.', 'Erreur');
            se = eye(3);
        else
            se = zeros(taille);
            mid = ceil(taille/2);
            se(mid,:) = 1;
            se(:,mid) = 1;
        end
    else
        se = ones(3);
    end
    
    % Dimensions de l'image et du SE
    [m, n] = size(imgBin);
    [sm, sn] = size(se);
    pad_m = floor(sm/2);
    pad_n = floor(sn/2);
    
    % Initialisation du résultat
    erosion = zeros(m, n);
    % Parcours de l'image (uniquement les pixels ayant un voisinage complet)
    for i = pad_m+1 : m - pad_m
        for j = pad_n+1 : n - pad_n
            region = imgBin(i-pad_m:i+pad_m, j-pad_n:j+pad_n);
            if all(region(se==1))
                erosion(i,j) = 1;
            else
                erosion(i,j) = 0;
            end
        end
    end
    % Fixation des bords à 0
    erosion(1:pad_m, :) = 0;
    erosion(m-pad_m+1:end, :) = 0;
    erosion(:, 1:pad_n) = 0;
    erosion(:, n-pad_n+1:end) = 0;
    
    % Affichage et mise à jour de l'histogramme
    imshow(erosion, 'Parent', axTraitee);
    axis(axTraitee, 'on');
    updateHistogram(axHistogramTraitee, erosion);
    end

    function appliquerDilatation(~,~)
        % Récupération de l'image
        img = getappdata(fig, 'imageOriginale');
        if isempty(img)
            errordlg('Veuillez ouvrir une image d''abord.', 'Erreur');
            return;
        end
        img = im2double(img);
        if size(img,3) == 3
            img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
        end
        imgBin = img > 0.5;

        % Sélection du SE
        choice = questdlg('Choisissez le type d''élément structurant:', 'Élément Structurant',...
                          'Disque', 'Carré', 'Croix', 'Disque');
        if strcmp(choice, 'Disque')
            prompt = {'Entrez le rayon du disque (ex: 3):'};
            reponse = inputdlg(prompt, 'Disque', [1 35], {'3'});
            if isempty(reponse)
                rayon = 3;
            else
                rayon = str2double(reponse{1});
            end
            diameter = 2*rayon + 1;
            [X, Y] = meshgrid(1:diameter, 1:diameter);
            center = rayon + 1;
            se = ((X - center).^2 + (Y - center).^2) <= rayon^2;
        elseif strcmp(choice, 'Carré')
            prompt = {'Entrez la taille du carré (impair, ex: 3):'};
            reponse = inputdlg(prompt, 'Carré', [1 35], {'3'});
            if isempty(reponse)
                taille = 3;
            else
                taille = str2double(reponse{1});
            end
            if mod(taille, 2) ~= 1
                errordlg('La taille doit être impaire.', 'Erreur');
                se = ones(3);
            else
                se = ones(taille);
            end
        elseif strcmp(choice, 'Croix')
            prompt = {'Entrez la taille de la croix (impair, ex: 3):'};
            reponse = inputdlg(prompt, 'Croix', [1 35], {'3'});
            if isempty(reponse)
                taille = 3;
            else
                taille = str2double(reponse{1});
            end
            if mod(taille, 2) ~= 1
                errordlg('La taille doit être impaire.', 'Erreur');
                se = eye(3);
            else
                se = zeros(taille);
                mid = ceil(taille/2);
                se(mid,:) = 1;
                se(:,mid) = 1;
            end
        else
            se = ones(3);
        end

        [m, n] = size(imgBin);
        [sm, sn] = size(se);
        pad_m = floor(sm/2);
        pad_n = floor(sn/2);

        dilatation = zeros(m, n);
        % Parcours de l'image pour la dilatation
        for i = pad_m+1 : m - pad_m
            for j = pad_n+1 : n - pad_n
                region = imgBin(i-pad_m:i+pad_m, j-pad_n:j+pad_n);
                if any(region(se==1))
                    dilatation(i,j) = 1;
                else
                    dilatation(i,j) = 0;
                end
            end
        end
        dilatation(1:pad_m, :) = 0;
        dilatation(m-pad_m+1:end, :) = 0;
        dilatation(:, 1:pad_n) = 0;
        dilatation(:, n-pad_n+1:end) = 0;

        imshow(dilatation, 'Parent', axTraitee);
        axis(axTraitee, 'on');
        updateHistogram(axHistogramTraitee, dilatation);
    end

    function appliquerOuverture(~,~)
        % Récupération et prétraitement de l'image
        img = getappdata(fig, 'imageOriginale');
        if isempty(img)
            errordlg('Veuillez ouvrir une image d''abord.', 'Erreur');
            return;
        end
        img = im2double(img);
        if size(img,3)==3
            img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
        end
        imgBin = img > 0.5;

        % Choix de l'élément structurant
        choice = questdlg('Choisissez le type d''élément structurant:', 'Élément Structurant',...
                          'Disque', 'Carré', 'Croix', 'Disque');
        if strcmp(choice, 'Disque')
            prompt = {'Entrez le rayon du disque (ex: 3):'};
            reponse = inputdlg(prompt, 'Disque', [1 35], {'3'});
            if isempty(reponse)
                rayon = 3;
            else
                rayon = str2double(reponse{1});
            end
            diameter = 2*rayon+1;
            [X, Y] = meshgrid(1:diameter, 1:diameter);
            center = rayon+1;
            se = ((X-center).^2 + (Y-center).^2) <= rayon^2;
        elseif strcmp(choice, 'Carré')
            prompt = {'Entrez la taille du carré (impair, ex: 3):'};
            reponse = inputdlg(prompt, 'Carré', [1 35], {'3'});
            if isempty(reponse)
                taille = 3;
            else
                taille = str2double(reponse{1});
            end
            if mod(taille,2) ~= 1
                errordlg('La taille doit être impaire.', 'Erreur');
                se = ones(3);
            else
                se = ones(taille);
            end
        elseif strcmp(choice, 'Croix')
            prompt = {'Entrez la taille de la croix (impair, ex: 3):'};
            reponse = inputdlg(prompt, 'Croix', [1 35], {'3'});
            if isempty(reponse)
                taille = 3;
            else
                taille = str2double(reponse{1});
            end
            if mod(taille,2) ~= 1
                errordlg('La taille doit être impaire.', 'Erreur');
                se = eye(3);
            else
                se = zeros(taille);
                mid = ceil(taille/2);
                se(mid,:) = 1;
                se(:,mid) = 1;
            end
        else
            se = ones(3);
        end

        [m, n] = size(imgBin);
        [sm, sn] = size(se);
        pad_m = floor(sm/2);
        pad_n = floor(sn/2);

        % Étape 1 : Érosion
        erosion = zeros(m, n);
        for i = pad_m+1 : m - pad_m
            for j = pad_n+1 : n - pad_n
                region = imgBin(i-pad_m:i+pad_m, j-pad_n:j+pad_n);
                if all(region(se==1))
                    erosion(i,j) = 1;
                else
                    erosion(i,j) = 0;
                end
            end
        end
        erosion(1:pad_m, :) = 0;
        erosion(m-pad_m+1:end, :) = 0;
        erosion(:, 1:pad_n) = 0;
        erosion(:, n-pad_n+1:end) = 0;

        % Étape 2 : Dilatation sur l'image érodée
        ouverture = zeros(m, n);
        for i = pad_m+1 : m - pad_m
            for j = pad_n+1 : n - pad_n
                region = erosion(i-pad_m:i+pad_m, j-pad_n:j+pad_n);
                if any(region(se==1))
                    ouverture(i,j) = 1;
                else
                    ouverture(i,j) = 0;
                end
            end
        end
        ouverture(1:pad_m, :) = 0;
        ouverture(m-pad_m+1:end, :) = 0;
        ouverture(:, 1:pad_n) = 0;
        ouverture(:, n-pad_n+1:end) = 0;

        imshow(ouverture, 'Parent', axTraitee);
        axis(axTraitee, 'on');
        updateHistogram(axHistogramTraitee, ouverture);
    end

    function appliquerFermeture(~,~)
        % Récupération et prétraitement
        img = getappdata(fig, 'imageOriginale');
        if isempty(img)
            errordlg('Veuillez ouvrir une image d''abord.', 'Erreur');
            return;
        end
        img = im2double(img);
        if size(img,3)==3
            img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
        end
        imgBin = img > 0.5;

        % Sélection du SE
        choice = questdlg('Choisissez le type d''élément structurant:', 'Élément Structurant',...
                          'Disque', 'Carré', 'Croix', 'Disque');
        if strcmp(choice, 'Disque')
            prompt = {'Entrez le rayon du disque (ex: 3):'};
            reponse = inputdlg(prompt, 'Disque', [1 35], {'3'});
            if isempty(reponse)
                rayon = 3;
            else
                rayon = str2double(reponse{1});
            end
            diameter = 2*rayon+1;
            [X, Y] = meshgrid(1:diameter, 1:diameter);
            center = rayon+1;
            se = ((X-center).^2 + (Y-center).^2) <= rayon^2;
        elseif strcmp(choice, 'Carré')
            prompt = {'Entrez la taille du carré (impair, ex: 3):'};
            reponse = inputdlg(prompt, 'Carré', [1 35], {'3'});
            if isempty(reponse)
                taille = 3;
            else
                taille = str2double(reponse{1});
            end
            if mod(taille,2) ~= 1
                errordlg('La taille doit être impaire.', 'Erreur');
                se = ones(3);
            else
                se = ones(taille);
            end
        elseif strcmp(choice, 'Croix')
            prompt = {'Entrez la taille de la croix (impair, ex: 3):'};
            reponse = inputdlg(prompt, 'Croix', [1 35], {'3'});
            if isempty(reponse)
                taille = 3;
            else
                taille = str2double(reponse{1});
            end
            if mod(taille,2) ~= 1
                errordlg('La taille doit être impaire.', 'Erreur');
                se = eye(3);
            else
                se = zeros(taille);
                mid = ceil(taille/2);
                se(mid,:) = 1;
                se(:,mid) = 1;
            end
        else
            se = ones(3);
        end

        [m, n] = size(imgBin);
        [sm, sn] = size(se);
        pad_m = floor(sm/2);
        pad_n = floor(sn/2);

        % Étape 1 : Dilatation
        dilation = zeros(m, n);
        for i = pad_m+1 : m - pad_m
            for j = pad_n+1 : n - pad_n
                region = imgBin(i-pad_m:i+pad_m, j-pad_n:j+pad_n);
                if any(region(se==1))
                    dilation(i,j) = 1;
                else
                    dilation(i,j) = 0;
                end
            end
        end
        dilation(1:pad_m, :) = 0;
        dilation(m-pad_m+1:end, :) = 0;
        dilation(:, 1:pad_n) = 0;
        dilation(:, n-pad_n+1:end) = 0;

        % Étape 2 : Érosion sur l'image dilatée
        fermeture = zeros(m, n);
        for i = pad_m+1 : m - pad_m
            for j = pad_n+1 : n - pad_n
                region = dilation(i-pad_m:i+pad_m, j-pad_n:j+pad_n);
                if all(region(se==1))
                    fermeture(i,j) = 1;
                else
                    fermeture(i,j) = 0;
                end
            end
        end
        fermeture(1:pad_m, :) = 0;
        fermeture(m-pad_m+1:end, :) = 0;
        fermeture(:, 1:pad_n) = 0;
        fermeture(:, n-pad_n+1:end) = 0;

        imshow(fermeture, 'Parent', axTraitee);
        axis(axTraitee, 'on');
        updateHistogram(axHistogramTraitee, fermeture);
    end

    function appliquerGradientInterne(~,~)
    % Récupération de l'image
    img = getappdata(fig, 'imageOriginale');
    if isempty(img)
        errordlg('Veuillez ouvrir une image d''abord.', 'Erreur');
        return;
    end
    % Conversion en double et passage en niveaux de gris
    img = im2double(img);
    if size(img,3)==3
        img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
    end
    % Seuillage pour obtenir l'image binaire
    imgBin = img > 0.5;
    
    % Choix de l'élément structurant
    choice = questdlg('Choisissez le type d''élément structurant:', 'Élément Structurant', ...
                      'Disque', 'Carré', 'Croix', 'Disque');
    if strcmp(choice, 'Disque')
        prompt = {'Entrez le rayon du disque (ex: 3):'};
        reponse = inputdlg(prompt, 'Disque', [1 35], {'3'});
        if isempty(reponse)
            rayon = 3;
        else
            rayon = str2double(reponse{1});
        end
        diameter = 2*rayon + 1;
        [X, Y] = meshgrid(1:diameter, 1:diameter);
        center = rayon + 1;
        se = ((X-center).^2 + (Y-center).^2) <= rayon^2;
    elseif strcmp(choice, 'Carré')
        prompt = {'Entrez la taille du carré (impair, ex: 3):'};
        reponse = inputdlg(prompt, 'Carré', [1 35], {'3'});
        if isempty(reponse)
            taille = 3;
        else
            taille = str2double(reponse{1});
        end
        if mod(taille, 2) ~= 1
            errordlg('La taille doit être impaire.', 'Erreur');
            se = ones(3);
        else
            se = ones(taille);
        end
    elseif strcmp(choice, 'Croix')
        prompt = {'Entrez la taille de la croix (impair, ex: 3):'};
        reponse = inputdlg(prompt, 'Croix', [1 35], {'3'});
        if isempty(reponse)
            taille = 3;
        else
            taille = str2double(reponse{1});
        end
        if mod(taille, 2) ~= 1
            errordlg('La taille doit être impaire.', 'Erreur');
            se = eye(3);
        else
            se = zeros(taille);
            mid = ceil(taille/2);
            se(mid, :) = 1;
            se(:, mid) = 1;
        end
    else
        se = ones(3);
    end

    % Dimensions de l'image et de l'élément structurant
    [m, n] = size(imgBin);
    [sm, sn] = size(se);
    pad_m = floor(sm/2);
    pad_n = floor(sn/2);
    
    % Calcul de l'érosion par boucles (pour les pixels avec voisinage complet)
    erosion = zeros(m, n);
    for i = pad_m+1 : m-pad_m
        for j = pad_n+1 : n-pad_n
            region = imgBin(i-pad_m:i+pad_m, j-pad_n:j+pad_n);
            if all(region(se == 1))
                erosion(i, j) = 1;
            else
                erosion(i, j) = 0;
            end
        end
    end
    % Fixation des bords non traités à 0
    erosion(1:pad_m, :) = 0;
    erosion(m-pad_m+1:end, :) = 0;
    erosion(:, 1:pad_n) = 0;
    erosion(:, n-pad_n+1:end) = 0;
    
    % Calcul du gradient interne : image binaire - érosion
    gradientInterne = imgBin - erosion;
    
    % Affichage du résultat
    imshow(gradientInterne, 'Parent', axTraitee);
    axis(axTraitee, 'on');
    updateHistogram(axHistogramTraitee, gradientInterne);
    end

    function appliquerGradientExterne(~,~)
    % Récupération de l'image
    img = getappdata(fig, 'imageOriginale');
    if isempty(img)
        errordlg('Veuillez ouvrir une image d''abord.', 'Erreur');
        return;
    end
    % Conversion en double et passage en niveaux de gris
    img = im2double(img);
    if size(img,3)==3
        img = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
    end
    % Seuillage pour obtenir l'image binaire
    imgBin = img > 0.5;
    
    % Choix de l'élément structurant
    choice = questdlg('Choisissez le type d''élément structurant:', 'Élément Structurant', ...
                      'Disque', 'Carré', 'Croix', 'Disque');
    if strcmp(choice, 'Disque')
        prompt = {'Entrez le rayon du disque (ex: 3):'};
        reponse = inputdlg(prompt, 'Disque', [1 35], {'3'});
        if isempty(reponse)
            rayon = 3;
        else
            rayon = str2double(reponse{1});
        end
        diameter = 2*rayon + 1;
        [X, Y] = meshgrid(1:diameter, 1:diameter);
        center = rayon + 1;
        se = ((X-center).^2 + (Y-center).^2) <= rayon^2;
    elseif strcmp(choice, 'Carré')
        prompt = {'Entrez la taille du carré (impair, ex: 3):'};
        reponse = inputdlg(prompt, 'Carré', [1 35], {'3'});
        if isempty(reponse)
            taille = 3;
        else
            taille = str2double(reponse{1});
        end
        if mod(taille, 2) ~= 1
            errordlg('La taille doit être impaire.', 'Erreur');
            se = ones(3);
        else
            se = ones(taille);
        end
    elseif strcmp(choice, 'Croix')
        prompt = {'Entrez la taille de la croix (impair, ex: 3):'};
        reponse = inputdlg(prompt, 'Croix', [1 35], {'3'});
        if isempty(reponse)
            taille = 3;
        else
            taille = str2double(reponse{1});
        end
        if mod(taille, 2) ~= 1
            errordlg('La taille doit être impaire.', 'Erreur');
            se = eye(3);
        else
            se = zeros(taille);
            mid = ceil(taille/2);
            se(mid, :) = 1;
            se(:, mid) = 1;
        end
    else
        se = ones(3);
    end

    % Dimensions de l'image et de l'élément structurant
    [m, n] = size(imgBin);
    [sm, sn] = size(se);
    pad_m = floor(sm/2);
    pad_n = floor(sn/2);
    
    % Calcul de la dilatation par boucles (pour les pixels avec voisinage complet)
    dilation = zeros(m, n);
    for i = pad_m+1 : m-pad_m
        for j = pad_n+1 : n-pad_n
            region = imgBin(i-pad_m:i+pad_m, j-pad_n:j+pad_n);
            if any(region(se == 1))
                dilation(i, j) = 1;
            else
                dilation(i, j) = 0;
            end
        end
    end
    % Fixation des bords non traités à 0
    dilation(1:pad_m, :) = 0;
    dilation(m-pad_m+1:end, :) = 0;
    dilation(:, 1:pad_n) = 0;
    dilation(:, n-pad_n+1:end) = 0;
    
    % Calcul du gradient externe : dilatation - image binaire
    gradientExterne = dilation - imgBin;
    
    % Affichage du résultat
    imshow(gradientExterne, 'Parent', axTraitee);
    axis(axTraitee, 'on');
    updateHistogram(axHistogramTraitee, gradientExterne);
end

    function appliquerGradientMorphologique(~,~)
    % Récupération et prétraitement
    img = getappdata(fig, 'imageOriginale');
    if isempty(img)
        errordlg('Veuillez ouvrir une image d''abord.', 'Erreur');
        return;
    end
    img = im2double(img);
    if size(img,3)==3
        imgGray = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
    else
        imgGray = img;
    end
    imgBin = imgGray > 0.5;
    
    % Choix du SE
    choice = questdlg('Choisissez le type d''élément structurant:', 'Élément Structurant',...
                      'Disque', 'Carré', 'Croix', 'Disque');
    if strcmp(choice,'Disque')
        prompt = {'Entrez le rayon du disque (ex: 3):'};
        reponse = inputdlg(prompt, 'Disque', [1 35], {'3'});
        if isempty(reponse)
            rayon = 3;
        else
            rayon = str2double(reponse{1});
        end
        diameter = 2*rayon+1;
        [X,Y] = meshgrid(1:diameter,1:diameter);
        center = rayon+1;
        se = ((X-center).^2+(Y-center).^2) <= rayon^2;
    elseif strcmp(choice,'Carré')
        prompt = {'Entrez la taille du carré (impair, ex: 3):'};
        reponse = inputdlg(prompt, 'Carré', [1 35], {'3'});
        if isempty(reponse)
            taille = 3;
        else
            taille = str2double(reponse{1});
        end
        if mod(taille,2)==0
            errordlg('La taille doit être impaire.', 'Erreur');
            se = ones(3);
        else
            se = ones(taille);
        end
    elseif strcmp(choice,'Croix')
        prompt = {'Entrez la taille de la croix (impair, ex: 3):'};
        reponse = inputdlg(prompt, 'Croix', [1 35], {'3'});
        if isempty(reponse)
            taille = 3;
        else
            taille = str2double(reponse{1});
        end
        if mod(taille,2)==0
            errordlg('La taille doit être impaire.', 'Erreur');
            se = eye(3);
        else
            se = zeros(taille);
            mid = ceil(taille/2);
            se(mid,:) = 1;
            se(:,mid) = 1;
        end
    else
        se = ones(3);
    end
    
    [m, n] = size(imgBin);
    [sm, sn] = size(se);
    pad_m = floor(sm/2);
    pad_n = floor(sn/2);
    
    % Calcul de l'Érosion
    erosion = zeros(m, n);
    for i = pad_m+1 : m - pad_m
        for j = pad_n+1 : n - pad_n
            region = imgBin(i-pad_m:i+pad_m, j-pad_n:j+pad_n);
            if all(region(se==1))
                erosion(i,j) = 1;
            else
                erosion(i,j) = 0;
            end
        end
    end
    erosion(1:pad_m, :) = 0;
    erosion(m-pad_m+1:end, :) = 0;
    erosion(:, 1:pad_n) = 0;
    erosion(:, n-pad_n+1:end) = 0;
    
    % Calcul de la Dilatation
    dilation = zeros(m, n);
    for i = pad_m+1 : m - pad_m
        for j = pad_n+1 : n - pad_n
            region = imgBin(i-pad_m:i+pad_m, j-pad_n:j+pad_n);
            if any(region(se==1))
                dilation(i,j) = 1;
            else
                dilation(i,j) = 0;
            end
        end
    end
    dilation(1:pad_m, :) = 0;
    dilation(m-pad_m+1:end, :) = 0;
    dilation(:, 1:pad_n) = 0;
    dilation(:, n-pad_n+1:end) = 0;
    
    % Gradient Morphologique = Dilatation - Érosion
    gradMorpho = dilation - erosion;
    minVal = min(gradMorpho(:));
    maxVal = max(gradMorpho(:));
    if maxVal ~= minVal
        gradMorpho = (gradMorpho - minVal) / (maxVal - minVal);
    end
    
    imshow(gradMorpho, 'Parent', axTraitee);
    axis(axTraitee, 'on');
    updateHistogram(axHistogramTraitee, gradMorpho);
    end

    
    %% Points d'Intérêt
    function appliquerSusan(~,~)
    % Récupération et conversion de l'image
    img = getappdata(fig, 'imageOriginale');
    if isempty(img)
        errordlg('Veuillez ouvrir une image d''abord.', 'Erreur');
        return;
    end
    img = im2double(img);
    if size(img,3) == 3
        imgGray = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
    else
        imgGray = img;
    end
    
    [m, n] = size(imgGray);
    radius = 3; 
    diameter = 2 * radius + 1;
    % Création d'un masque circulaire (SE) de taille diameter x diameter
    [X, Y] = meshgrid(1:diameter, 1:diameter);
    center = radius + 1;
    se = ((X - center).^2 + (Y - center).^2) <= radius^2;
    
    t = 0.1;  % seuil de similarité
    corners = zeros(m, n);
    
    % Traitement uniquement pour les pixels dont le voisinage complet est disponible
    for i = radius+1 : m - radius
        for j = radius+1 : n - radius
            region = imgGray(i - radius : i + radius, j - radius : j + radius);
            centerVal = imgGray(i, j);
            similar = abs(region - centerVal) < t;
            % Si le nombre de pixels similaires (dans le masque circulaire) est
            % inférieur à 50 % du nombre total de pixels dans le masque, on marque un coin
            if sum(similar(se == 1)) < 0.5 * sum(se(:))
                corners(i, j) = 1;
            end
        end
    end
    
    % Affichage du résultat
    imshow(img, 'Parent', axTraitee);
    axis(axTraitee, 'on');
    hold(axTraitee, 'on');
    [r, c] = find(corners);
    plot(axTraitee, c, r, 'r*');
    hold(axTraitee, 'off');
    updateHistogram(axHistogramTraitee, img);
    end

    function appliquerHarris(~,~)
    % Récupération et conversion de l'image
    img = getappdata(fig, 'imageOriginale');
    if isempty(img)
        errordlg('Veuillez ouvrir une image d''abord.', 'Erreur');
        return;
    end
    img = im2double(img);
    if size(img,3) == 3
        imgGray = 0.2989*img(:,:,1) + 0.5870*img(:,:,2) + 0.1140*img(:,:,3);
    else
        imgGray = img;
    end
    
    [m, n] = size(imgGray);
    % Définition des filtres Sobel et leur retournement (pour la convolution)
    sobelX = [-1 0 1; -2 0 2; -1 0 1];
    sobelY = [-1 -2 -1; 0 0 0; 1 2 1];
    kFlipX = rot90(sobelX, 2);
    kFlipY = rot90(sobelY, 2);
    
    % Initialisation des gradients
    Ix = zeros(m, n);
    Iy = zeros(m, n);
    % Calcul des gradients uniquement pour les pixels internes (i=2:m-1, j=2:n-1)
    for i = 2 : m-1
        for j = 2 : n-1
            region = imgGray(i-1:i+1, j-1:j+1);
            Ix(i, j) = sum(sum(region .* kFlipX));
            Iy(i, j) = sum(sum(region .* kFlipY));
        end
    end
    
    % Calcul des produits dérivés
    Ix2 = Ix .^ 2;
    Iy2 = Iy .^ 2;
    Ixy = Ix .* Iy;
    
    % Calcul de la moyenne locale sur une fenêtre 3x3 par boucles (pour les pixels internes)
    Sx2 = zeros(m, n);
    Sy2 = zeros(m, n);
    Sxy = zeros(m, n);
    for i = 2 : m-1
        for j = 2 : n-1
            Sx2(i, j) = mean(mean(Ix2(i-1:i+1, j-1:j+1)));
            Sy2(i, j) = mean(mean(Iy2(i-1:i+1, j-1:j+1)));
            Sxy(i, j) = mean(mean(Ixy(i-1:i+1, j-1:j+1)));
        end
    end
    
    % Calcul de la réponse de Harris
    k = 0.04;
    R = zeros(m, n);
    % Calcul pour les pixels internes
    for i = 2 : m-1
        for j = 2 : n-1
            R(i, j) = (Sx2(i, j) * Sy2(i, j) - Sxy(i, j)^2) - k*(Sx2(i, j) + Sy2(i, j))^2;
        end
    end
    
    % Seuillage pour détecter les coins
    threshold = 0.01 * max(R(:));
    corners = (R > threshold);
    
    % Affichage des coins sur l'image d'origine
    imshow(img, 'Parent', axTraitee);
    axis(axTraitee, 'on');
    hold(axTraitee, 'on');
    [r, c] = find(corners);
    plot(axTraitee, c, r, 'g*');
    hold(axTraitee, 'off');
    updateHistogram(axHistogramTraitee, img);
    end

    %% Fonction auxiliaire
    function updateHistogram(ax, img)
         if size(img,3)==3
             imgGray = 0.2989*img(:,:,1)+0.5870*img(:,:,2)+0.1140*img(:,:,3);
         else
             imgGray = img;
         end
         minVal = min(imgGray(:)); maxVal = max(imgGray(:));
         if maxVal==minVal, imgNorm = imgGray; else, imgNorm = (imgGray-minVal)/(maxVal-minVal); end
         imgUint8 = uint8(255*imgNorm);
         counts = zeros(1,256);
         for i=1:numel(imgUint8)
             val = double(imgUint8(i));
             bin = min(256, max(1, round(val*255/255)+1));
             counts(bin) = counts(bin) + 1;
         end
         axes(ax);
         bar(0:255, counts, 'FaceColor',[0.2 0.2 0.5]);
         xlim([0 255]); xlabel('Intensité'); ylabel('Nombre de pixels');
    end

end
