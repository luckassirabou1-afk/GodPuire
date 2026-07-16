import ChurchesService from "../services/churches.service.js";
import asyncHandler from "../utils/asyncHandler.js";

class ChurchesController {
  /**
   * GET /api/v1/churches/public
   */
  getPublicChurches = asyncHandler(async (req, res) => {
    const churches = await ChurchesService.getPublicChurches();

    res.status(200).json({
      success: true,
      count: churches.length,
      data: churches,
    });
  });

  /**
   * GET /api/v1/churches
   */
  getAllChurches = asyncHandler(async (req, res) => {
    const churches = await ChurchesService.getAllChurches();

    res.status(200).json({
      success: true,
      count: churches.length,
      data: churches,
    });
  });

  /**
   * GET /api/v1/churches/:id
   */
  getChurchById = asyncHandler(async (req, res) => {
    const church = await ChurchesService.getChurchById(req.params.id);

    res.status(200).json({
      success: true,
      data: church,
    });
  });

  /**
   * POST /api/v1/admin/churches
   */
  createChurch = asyncHandler(async (req, res) => {
    const church = await ChurchesService.createChurch(req.body);

    res.status(201).json({
      success: true,
      message: "Church created successfully.",
      data: church,
    });
  });

  /**
   * PATCH /api/v1/admin/churches/:id
   */
  updateChurch = asyncHandler(async (req, res) => {
    const church = await ChurchesService.updateChurch(
      req.params.id,
      req.body
    );

    res.status(200).json({
      success: true,
      message: "Church updated successfully.",
      data: church,
    });
  });

  /**
   * DELETE /api/v1/admin/churches/:id
   */
  deleteChurch = asyncHandler(async (req, res) => {
    const result = await ChurchesService.deleteChurch(req.params.id);

    res.status(200).json({
      success: true,
      ...result,
    });
  });
}

export default new ChurchesController();