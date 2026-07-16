import ChurchesRepository from "../repositories/churches.repository.js";
import ApiError from "../utils/ApiError.js";

class ChurchesService {

  async getPublicChurches() {
    return await ChurchesRepository.findPublic();
  }

  async getAllChurches() {
    return await ChurchesRepository.findAll();
  }

  async getChurchById(id) {

    const church = await ChurchesRepository.findById(id);

    if (!church) {
      throw new ApiError(404, "Church not found.");
    }

    return church;
  }

  async createChurch(data) {

    const exists =
      await ChurchesRepository.existsByName(data.name);

    if (exists) {
      throw new ApiError(
        409,
        "A church with this name already exists."
      );
    }

    return await ChurchesRepository.create(data);
  }

  async updateChurch(id, data) {

    await this.getChurchById(id);

    return await ChurchesRepository.update(id, data);
  }

  async activateChurch(id) {

    await this.getChurchById(id);

    return await ChurchesRepository.changeStatus(
      id,
      "active"
    );
  }

  async deactivateChurch(id) {

    await this.getChurchById(id);

    return await ChurchesRepository.changeStatus(
      id,
      "inactive"
    );
  }

  async suspendChurch(id) {

    await this.getChurchById(id);

    return await ChurchesRepository.changeStatus(
      id,
      "suspended"
    );
  }

  async deleteChurch(id) {

    await this.getChurchById(id);

    await ChurchesRepository.delete(id);

    return {
      message: "Church deleted successfully."
    };
  }

}

export default new ChurchesService();