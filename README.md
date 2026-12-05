# SAR-Despeckling
This is a re-implementation of the hybrid-MVM algorithm proposed in Alex Batts and Brian Rigling's paper, "Joint Power/Amplitude Spectral Estimation for SAR Image Stabilization". This was the result of my final project for the class ECE 6240 Digital Image Processing taught by Dr. Jia Li at Oakland University.

In order to run the experiments in the code, the .sicd files need to be obtained from Umbra's Synthetic Aperture Radar (SAR) Open Data.
https://registry.opendata.aws/umbra-open-data

The names of the images used from their database are:
- Semisopochnoi_SICD.nitf
- Indiana_SAR_SICD.nitf
- 2023-11-19-16-12-16_UMBRA-05_SICD.nitf

Additionally, the National Geospatial-Intelligence Agency's “MATLAB SAR Toolbox” is required in order to use the .sicd files.
https://github.com/ngageoint/MATLAB_SAR

The code fully implements Batts and Rigling's hybrid-MVM estimate, but currently the AS estimate used for its phase component is commented out. This is because only the PSD estimate is required for the provided experiements.

A detailed derivation and analysis of the algorithm can be found in "paper.pdf".
